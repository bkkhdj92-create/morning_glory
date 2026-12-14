package ma.morningglory.service;

import ma.morningglory.dto.CatalogAndAdminDtos.AdminStatsDto;
import ma.morningglory.dto.CatalogAndAdminDtos.AdminUserDto;
import ma.morningglory.dto.CatalogAndAdminDtos.GrowthPointDto;
import ma.morningglory.dto.CatalogAndAdminDtos.UpdateAdminUserRequest;
import ma.morningglory.dto.GardenDtos.DeviceDto;
import ma.morningglory.dto.IotDtos.CreateClientDeviceRequest;
import ma.morningglory.dto.IotDtos.UpdateDeviceRequest;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.Device;
import ma.morningglory.model.User;
import ma.morningglory.model.Zone;
import ma.morningglory.model.enums.AlertSeverity;
import ma.morningglory.model.enums.DeviceStatus;
import ma.morningglory.model.enums.RequestStatus;
import ma.morningglory.repository.*;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Instant;
import java.util.List;
import java.util.UUID;

@Service
public class AdminService {

    private final UserRepository userRepository;
    private final GardenRepository gardenRepository;
    private final ZoneRepository zoneRepository;
    private final DeviceRepository deviceRepository;
    private final AlertRepository alertRepository;
    private final GardenerRequestRepository gardenerRequestRepository;
    private final IrrigationLogRepository irrigationLogRepository;
    private final ClientGardenService clientGardenService;

    public AdminService(UserRepository userRepository,
                        GardenRepository gardenRepository,
                        ZoneRepository zoneRepository,
                        DeviceRepository deviceRepository,
                        AlertRepository alertRepository,
                        GardenerRequestRepository gardenerRequestRepository,
                        IrrigationLogRepository irrigationLogRepository,
                        ClientGardenService clientGardenService) {
        this.userRepository = userRepository;
        this.gardenRepository = gardenRepository;
        this.zoneRepository = zoneRepository;
        this.deviceRepository = deviceRepository;
        this.alertRepository = alertRepository;
        this.gardenerRequestRepository = gardenerRequestRepository;
        this.irrigationLogRepository = irrigationLogRepository;
        this.clientGardenService = clientGardenService;
    }

    @Transactional(readOnly = true)
    public AdminStatsDto getStats() {
        long totalUsers = userRepository.count();
        long totalGardens = gardenRepository.count();
        long totalDevices = deviceRepository.count();
        long onlineDevices = deviceRepository.countByStatus(DeviceStatus.ONLINE);
        long criticalAlerts = alertRepository.countBySeverityAndIsResolvedFalse(AlertSeverity.CRITICAL);
        long openAlerts = alertRepository.countByIsResolvedFalse();
        long pendingRequests = gardenerRequestRepository.countByStatus(RequestStatus.PENDING);

        BigDecimal totalWater = irrigationLogRepository.sumTotalWaterUsed();
        if (totalWater == null) totalWater = BigDecimal.ZERO;
        BigDecimal savedWater = totalWater.multiply(BigDecimal.valueOf(0.45)).setScale(2, RoundingMode.HALF_UP);

        List<GrowthPointDto> growth = List.of(
                new GrowthPointDto("Jan", Math.max(1, totalGardens / 3), BigDecimal.valueOf(420)),
                new GrowthPointDto("Fév", Math.max(1, totalGardens / 2), BigDecimal.valueOf(680)),
                new GrowthPointDto("Mar", Math.max(1, (totalGardens * 2) / 3), BigDecimal.valueOf(950)),
                new GrowthPointDto("Avr", totalGardens, savedWater.add(BigDecimal.valueOf(1240)))
        );

        return new AdminStatsDto(
                totalUsers,
                totalGardens,
                onlineDevices,
                totalDevices,
                criticalAlerts,
                openAlerts,
                pendingRequests,
                totalWater.setScale(2, RoundingMode.HALF_UP),
                savedWater,
                growth
        );
    }

    @Transactional(readOnly = true)
    public List<AdminUserDto> listUsers() {
        return userRepository.findAll().stream()
                .map(u -> new AdminUserDto(
                        u.getId(),
                        u.getFullName(),
                        u.getEmail(),
                        u.getPhone(),
                        u.getCity(),
                        u.getRole(),
                        u.isEnabled(),
                        gardenRepository.findByUserIdOrderByCreatedAtDesc(u.getId()).size(),
                        u.getCreatedAt()
                ))
                .toList();
    }

    @Transactional
    public AdminUserDto updateUser(Long id, UpdateAdminUserRequest req) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Utilisateur introuvable."));
        if (req.role() != null) {
            user.setRole(req.role());
        }
        if (req.enabled() != null) {
            user.setEnabled(req.enabled());
        }
        User saved = userRepository.save(user);
        return new AdminUserDto(
                saved.getId(),
                saved.getFullName(),
                saved.getEmail(),
                saved.getPhone(),
                saved.getCity(),
                saved.getRole(),
                saved.isEnabled(),
                gardenRepository.findByUserIdOrderByCreatedAtDesc(saved.getId()).size(),
                saved.getCreatedAt()
        );
    }

    @Transactional
    public void deleteUser(Long id) {
        if (!userRepository.existsById(id)) {
            throw new ApiException(HttpStatus.NOT_FOUND, "Utilisateur introuvable.");
        }
        userRepository.deleteById(id);
    }

    @Transactional(readOnly = true)
    public List<DeviceDto> listAllDevices() {
        return deviceRepository.findAll().stream()
                .map(clientGardenService::toDeviceDto)
                .toList();
    }

    @Transactional
    public DeviceDto createAdminDevice(CreateClientDeviceRequest req) {
        Zone zone = zoneRepository.findById(req.zoneId())
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Zone introuvable."));
        if (deviceRepository.findByDeviceUid(req.deviceUid().trim()).isPresent()) {
            throw new ApiException(HttpStatus.CONFLICT, "UID de capteur déjà enregistré.");
        }
        Device device = new Device();
        device.setZone(zone);
        device.setDeviceUid(req.deviceUid().trim());
        device.setDeviceType(req.deviceType());
        device.setProtocol(req.protocol());
        device.setStreamUrl(req.streamUrl());
        device.setDeviceApiKey("mg-esp32-" + UUID.randomUUID().toString().replace("-", "").substring(0, 16));
        device.setStatus(DeviceStatus.ONLINE);
        device.setLastSeenAt(Instant.now());
        return clientGardenService.toDeviceDto(deviceRepository.save(device));
    }

    @Transactional
    public DeviceDto updateDevice(Long deviceId, UpdateDeviceRequest req) {
        Device device = deviceRepository.findById(deviceId)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Appareil introuvable."));
        if (req.status() != null) device.setStatus(req.status());
        if (req.protocol() != null) device.setProtocol(req.protocol());
        if (req.streamUrl() != null) device.setStreamUrl(req.streamUrl());
        return clientGardenService.toDeviceDto(deviceRepository.save(device));
    }
}
