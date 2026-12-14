package ma.morningglory.repository;

import ma.morningglory.model.Zone;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface ZoneRepository extends JpaRepository<Zone, Long> {
    List<Zone> findByGardenIdOrderByIdAsc(Long gardenId);
    Optional<Zone> findByIdAndGardenUserId(Long zoneId, Long userId);
}
