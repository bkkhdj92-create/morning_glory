package ma.morningglory.repository;

import ma.morningglory.model.Garden;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface GardenRepository extends JpaRepository<Garden, Long> {
    List<Garden> findByUserIdOrderByCreatedAtDesc(Long userId);
    Optional<Garden> findByIdAndUserId(Long id, Long userId);
}
