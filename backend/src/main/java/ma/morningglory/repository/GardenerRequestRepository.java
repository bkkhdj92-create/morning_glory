package ma.morningglory.repository;

import ma.morningglory.model.GardenerRequest;
import ma.morningglory.model.enums.RequestStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface GardenerRequestRepository extends JpaRepository<GardenerRequest, Long> {
    List<GardenerRequest> findByUserIdOrderByCreatedAtDesc(Long userId);
    List<GardenerRequest> findAllByOrderByCreatedAtDesc();
    long countByStatus(RequestStatus status);
}
