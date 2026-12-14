package ma.morningglory.controller;

import jakarta.validation.Valid;
import ma.morningglory.dto.CatalogAndAdminDtos.ChatMessageDto;
import ma.morningglory.dto.CatalogAndAdminDtos.ChatReplyResponse;
import ma.morningglory.dto.CatalogAndAdminDtos.ChatSendRequest;
import ma.morningglory.security.CustomUserDetails;
import ma.morningglory.service.chat.ChatService;
import ma.morningglory.service.chat.GardenContextService;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/chat")
public class ChatController {

    private final ChatService chatService;
    private final GardenContextService gardenContextService;

    public ChatController(ChatService chatService, GardenContextService gardenContextService) {
        this.chatService = chatService;
        this.gardenContextService = gardenContextService;
    }

    @GetMapping("/history")
    public List<ChatMessageDto> history(@AuthenticationPrincipal CustomUserDetails user) {
        return chatService.getHistory(user.getId());
    }

    @GetMapping("/context")
    public Map<String, Object> context(@AuthenticationPrincipal CustomUserDetails user,
                                       @RequestParam(required = false) Long gardenId) {
        var snapshot = gardenContextService.buildContext(user.getId(), gardenId);
        return Map.of(
                "primaryGardenName", snapshot.primaryGardenName(),
                "zoneCount", snapshot.zoneCount(),
                "summary", snapshot.summaryForPrompt()
        );
    }

    @PostMapping("/message")
    public ChatReplyResponse sendMessage(@AuthenticationPrincipal CustomUserDetails user,
                                         @Valid @RequestBody ChatSendRequest request) {
        return chatService.sendMessage(user.getId(), request);
    }
}
