package ma.morningglory.service.chat;

import ma.morningglory.dto.CatalogAndAdminDtos.ChatMessageDto;
import ma.morningglory.dto.CatalogAndAdminDtos.ChatReplyResponse;
import ma.morningglory.dto.CatalogAndAdminDtos.ChatSendRequest;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.ChatMessage;
import ma.morningglory.model.User;
import ma.morningglory.model.enums.ChatSender;
import ma.morningglory.repository.ChatMessageRepository;
import ma.morningglory.repository.UserRepository;
import ma.morningglory.service.chat.ChatModel.ChatModelResult;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class ChatService {

    private final ChatMessageRepository chatMessageRepository;
    private final UserRepository userRepository;
    private final GardenContextService gardenContextService;
    private final ChatModel chatModel;

    public ChatService(ChatMessageRepository chatMessageRepository,
                       UserRepository userRepository,
                       GardenContextService gardenContextService,
                       ChatModel chatModel) {
        this.chatMessageRepository = chatMessageRepository;
        this.userRepository = userRepository;
        this.gardenContextService = gardenContextService;
        this.chatModel = chatModel;
    }

    @Transactional(readOnly = true)
    public List<ChatMessageDto> getHistory(Long userId) {
        return chatMessageRepository.findTop40ByUserIdOrderByCreatedAtAsc(userId).stream()
                .map(this::toDto)
                .toList();
    }

    @Transactional
    public ChatReplyResponse sendMessage(Long userId, ChatSendRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Utilisateur introuvable."));

        GardenContextSnapshot context = gardenContextService.buildContext(userId, request.gardenId());

        ChatMessage userMsg = new ChatMessage();
        userMsg.setUser(user);
        userMsg.setSender(ChatSender.USER);
        userMsg.setMessageText(request.message().trim());
        userMsg.setContextSnapshot(context.summaryForPrompt());
        ChatMessage savedUserMsg = chatMessageRepository.save(userMsg);

        ChatModelResult result = chatModel.generateReply(request.message().trim(), context);

        ChatMessage botMsg = new ChatMessage();
        botMsg.setUser(user);
        botMsg.setSender(ChatSender.BOT);
        botMsg.setMessageText(result.reply());
        botMsg.setContextSnapshot(context.summaryForPrompt());
        ChatMessage savedBotMsg = chatMessageRepository.save(botMsg);

        String shortBanner = context.primaryGardenName() + " — " + context.zoneCount() + " zone(s)";
        return new ChatReplyResponse(
                toDto(savedUserMsg),
                toDto(savedBotMsg),
                shortBanner,
                result.suggestGardenerAction()
        );
    }

    private ChatMessageDto toDto(ChatMessage m) {
        return new ChatMessageDto(m.getId(), m.getSender().name(), m.getMessageText(), m.getCreatedAt());
    }
}
