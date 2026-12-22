package ma.morningglory.service.chat;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;

import java.util.List;
import java.util.Map;

@Service
@ConditionalOnProperty(name = "app.chat.mode", havingValue = "GEMINI")
public class GeminiChatModel implements ChatModel {

    private static final Logger log = LoggerFactory.getLogger(GeminiChatModel.class);

    private final RestClient restClient;
    private final String apiKey;
    private final String model;
    private final MockChatModel fallbackModel;

    public GeminiChatModel(@Value("${app.gemini.api-key:}") String apiKey,
                           @Value("${app.gemini.model:}") String model,
                           org.springframework.jdbc.core.JdbcTemplate jdbc) {
        this.apiKey = apiKey;
        this.model = model;
        this.fallbackModel = new MockChatModel(jdbc);
        this.restClient = RestClient.builder()
                .baseUrl("https://generativelanguage.googleapis.com")
                .build();
    }

    @Override
    @SuppressWarnings("unchecked")
    public ChatModelResult generateReply(String userMessage, GardenContextSnapshot context) {
        if (apiKey == null || apiKey.isBlank() || model == null || model.isBlank()) {
            log.warn("GEMINI_API_KEY ou GEMINI_MODEL absente : bascule automatique sur la base de connaissances locale.");
            return fallbackModel.generateReply(userMessage, context);
        }

        String systemPrompt = """
                Tu es l'assistant agronome IA de Morning Glory (Maroc, basé à Tétouan).
                Tu réponds de manière claire, concise et bienveillante dans la langue de l'utilisateur (Français ou Arabe).
                Voici les données temps réel du jardin de l'utilisateur :
                """ + context.summaryForPrompt() + """
                
                Si le problème nécessite une intervention physique (fuite d'eau, maladie avancée, installation capteur),
                termine en conseillant de cliquer sur le bouton « Demander un jardinier ».
                """;

        Map<String, Object> payload = Map.of(
                "system_instruction", Map.of("parts", List.of(Map.of("text", systemPrompt))),
                "contents", List.of(Map.of("parts", List.of(Map.of("text", userMessage))))
        );

        try {
            Map<String, Object> response = restClient.post()
                    .uri("/v1beta/models/{model}:generateContent?key={key}", model, apiKey)
                    .contentType(MediaType.APPLICATION_JSON)
                    .body(payload)
                    .retrieve()
                    .body(Map.class);

            String text = extractText(response);
            if (text == null || text.isBlank()) {
                return fallbackModel.generateReply(userMessage, context);
            }
            boolean suggestGardener = context.hasLeakAlert()
                    || context.hasDiseaseAlert()
                    || text.toLowerCase().contains("jardinier");
            return new ChatModelResult(text, suggestGardener);
        } catch (Exception ex) {
            log.error("Erreur appel Gemini API : {}", ex.getMessage());
            return fallbackModel.generateReply(userMessage, context);
        }
    }

    @SuppressWarnings("unchecked")
    private String extractText(Map<String, Object> response) {
        if (response == null) return null;
        Object candidatesObj = response.get("candidates");
        if (!(candidatesObj instanceof List<?> candidates) || candidates.isEmpty()) return null;
        Object first = candidates.get(0);
        if (!(first instanceof Map<?, ?> firstMap)) return null;
        Object contentObj = firstMap.get("content");
        if (!(contentObj instanceof Map<?, ?> contentMap)) return null;
        Object partsObj = contentMap.get("parts");
        if (!(partsObj instanceof List<?> parts) || parts.isEmpty()) return null;
        Object firstPart = parts.get(0);
        if (!(firstPart instanceof Map<?, ?> partMap)) return null;
        Object text = partMap.get("text");
        return text != null ? text.toString() : null;
    }
}
