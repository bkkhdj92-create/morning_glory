package ma.morningglory.repository;

import ma.morningglory.model.Alert;
import ma.morningglory.model.enums.AlertSeverity;
import ma.morningglory.model.enums.AlertType;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface AlertRepository extends JpaRepository<Alert, Long> {
    List<Alert> findByGardenIdOrderByCreatedAtDesc(Long gardenId);
    List<Alert> findByGardenIdAndIsResolvedFalseOrderByCreatedAtDesc(Long gardenId);
    Optional<Alert> findByIdAndGardenUserId(Long alertId, Long userId);
    boolean existsByZoneIdAndAlertTypeAndIsResolvedFalse(Long zoneId, AlertType alertType);
    long countBySeverityAndIsResolvedFalse(AlertSeverity severity);
    long countByIsResolvedFalse();
}
