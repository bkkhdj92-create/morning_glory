package ma.morningglory.repository;

import ma.morningglory.model.SensorReading;
import org.springframework.data.jpa.repository.JpaRepository;

import java.time.Instant;
import java.util.List;
import java.util.Optional;

public interface SensorReadingRepository extends JpaRepository<SensorReading, Long> {
    Optional<SensorReading> findTopByZoneIdOrderByRecordedAtDesc(Long zoneId);
    List<SensorReading> findByZoneIdAndRecordedAtAfterOrderByRecordedAtAsc(Long zoneId, Instant since);
    List<SensorReading> findByZoneGardenIdAndRecordedAtAfterOrderByRecordedAtAsc(Long gardenId, Instant since);
}
