package ma.morningglory.repository;

import ma.morningglory.model.Device;
import ma.morningglory.model.enums.DeviceStatus;
import ma.morningglory.model.enums.DeviceType;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface DeviceRepository extends JpaRepository<Device, Long> {
    Optional<Device> findByDeviceUid(String deviceUid);
    List<Device> findByZoneGardenIdOrderByIdAsc(Long gardenId);
    List<Device> findByZoneIdOrderByIdAsc(Long zoneId);
    List<Device> findByZoneGardenUserIdOrderByIdAsc(Long userId);
    long countByStatus(DeviceStatus status);
    List<Device> findByDeviceTypeNot(DeviceType type);
}
