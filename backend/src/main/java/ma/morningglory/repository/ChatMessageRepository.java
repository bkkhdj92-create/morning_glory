package ma.morningglory.repository;

import ma.morningglory.model.ChatMessage;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ChatMessageRepository extends JpaRepository<ChatMessage, Long> {
    List<ChatMessage> findTop40ByUserIdOrderByCreatedAtAsc(Long userId);
}
