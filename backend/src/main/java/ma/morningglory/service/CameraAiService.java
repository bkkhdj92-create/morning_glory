package ma.morningglory.service;

import ma.morningglory.dto.IotDtos.CameraDiagnosisResponse;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.Garden;
import ma.morningglory.repository.GardenRepository;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.time.Instant;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class CameraAiService {

    private final GardenRepository gardenRepository;
    private final JdbcTemplate jdbc;

    public CameraAiService(GardenRepository gardenRepository, JdbcTemplate jdbc) {
        this.gardenRepository = gardenRepository;
        this.jdbc = jdbc;
    }

    @Transactional
    public CameraDiagnosisResponse analyzePlantImage(Long gardenId,
                                                     Long zoneId,
                                                     Long userId,
                                                     boolean isAdmin,
                                                     MultipartFile file,
                                                     String frameSource) {
        Garden garden = isAdmin
                ? gardenRepository.findById(gardenId).orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Jardin introuvable."))
                : gardenRepository.findByIdAndUserId(gardenId, userId)
                        .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Accès refusé à ce jardin."));

        // Vérification réelle en base de données : existe-t-il un modèle IA actif ?
        List<Map<String, Object>> activeModels = jdbc.queryForList("""
            SELECT code, name, version, provider, endpoint_env
              FROM ai_models
             WHERE task IN ('DISEASE_CLASSIFICATION', 'SPECIES_IDENTIFICATION')
               AND is_active = TRUE
             ORDER BY id ASC
            """);

        String originalName = (file != null && file.getOriginalFilename() != null && !file.getOriginalFilename().isBlank())
                ? file.getOriginalFilename()
                : (frameSource != null && !frameSource.isBlank() ? frameSource : "photo-utilisateur");
        String safeImageRef = "upload://" + originalName.replaceAll("[^a-zA-Z0-9._-]", "_");

        String status = "MODEL_UNAVAILABLE";
        String healthLabel = "Diagnostic IA indisponible";
        String detectedCondition = activeModels.isEmpty()
                ? "Aucun modèle de vision IA n'est actuellement actif"
                : "Modèle enregistré mais service d'inférence externe non connecté";
        String treatmentAdvice = "Pour garantir votre sécurité agronomique, Morning Glory ne génère jamais de diagnostic inventé ou aléatoire. "
                + "Les modèles enregistrés en base (plantvillage-cnn, plantid-api) sont actuellement inactifs (is_active = FALSE). "
                + "En attendant l'activation d'un modèle IA entraîné (PlantVillage/PlantDoc) ou d'une API externe configurée, "
                + "consultez le guide officiel des 28 maladies dans la base ou demandez l'intervention d'un jardinier terrain.";

        String modelCode = null;
        String modelVersion = null;
        if (!activeModels.isEmpty()) {
            Map<String, Object> m = activeModels.get(0);
            modelCode = (String) m.get("code");
            modelVersion = (String) m.get("version");
        }

        // Enregistrement honnête dans diagnosis_history (conformément à docs/AI_SCANNER.md)
        jdbc.update("""
            INSERT INTO diagnosis_history (user_id, garden_id, image_url, diagnosis_result, status, confidence_score, model_code, model_version, recommendations)
            VALUES (?, ?, ?, ?, ?, NULL, ?, ?, ?)
            """,
                userId,
                garden.getId(),
                safeImageRef,
                detectedCondition,
                status,
                modelCode,
                modelVersion,
                treatmentAdvice
        );

        return new CameraDiagnosisResponse(
                status,
                healthLabel,
                detectedCondition,
                0,
                treatmentAdvice,
                false,
                Instant.now()
        );
    }

    public List<Map<String, Object>> getDiagnosisHistory(Long userId) {
        return jdbc.query("""
            SELECT dh.id, dh.garden_id, g.name AS garden_name, dh.image_url, dh.diagnosis_result,
                   dh.status, dh.confidence_score, dh.model_code, dh.recommendations, dh.diagnosis_date
              FROM diagnosis_history dh
              LEFT JOIN gardens g ON g.id = dh.garden_id
             WHERE dh.user_id = ?
             ORDER BY dh.diagnosis_date DESC
             LIMIT 20
            """, (rs, rn) -> {
            Map<String, Object> m = new LinkedHashMap<>();
            m.put("id", rs.getLong("id"));
            m.put("gardenId", rs.getObject("garden_id"));
            m.put("gardenName", rs.getString("garden_name"));
            m.put("imageUrl", rs.getString("image_url"));
            m.put("diagnosisResult", rs.getString("diagnosis_result"));
            m.put("status", rs.getString("status"));
            m.put("confidenceScore", rs.getBigDecimal("confidence_score"));
            m.put("modelCode", rs.getString("model_code"));
            m.put("recommendations", rs.getString("recommendations"));
            m.put("diagnosisDate", rs.getTimestamp("diagnosis_date").toInstant().toString());
            return m;
        }, userId);
    }
}
