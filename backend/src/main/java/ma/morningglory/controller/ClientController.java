package ma.morningglory.controller;

import jakarta.validation.Valid;
import ma.morningglory.dto.CatalogAndAdminDtos.AddGardenPlantRequest;
import ma.morningglory.dto.CatalogAndAdminDtos.CreateGardenerRequestDto;
import ma.morningglory.dto.CatalogAndAdminDtos.GardenerRequestDto;
import ma.morningglory.dto.GardenDtos.*;
import ma.morningglory.dto.IotDtos.CreateClientDeviceRequest;
import ma.morningglory.security.CustomUserDetails;
import ma.morningglory.service.ClientGardenService;
import ma.morningglory.service.GardenerRequestService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/client")
@PreAuthorize("hasAnyRole('USER', 'PRO', 'ADMIN')")
public class ClientController {

    private final ClientGardenService clientGardenService;
    private final GardenerRequestService gardenerRequestService;

    public ClientController(ClientGardenService clientGardenService,
                            GardenerRequestService gardenerRequestService) {
        this.clientGardenService = clientGardenService;
        this.gardenerRequestService = gardenerRequestService;
    }

    @GetMapping("/gardens")
    public List<GardenDto> listGardens(@AuthenticationPrincipal CustomUserDetails user) {
        return clientGardenService.getUserGardens(user.getId());
    }

    @PostMapping("/gardens")
    public ResponseEntity<GardenDto> createGarden(@AuthenticationPrincipal CustomUserDetails user,
                                                  @Valid @RequestBody CreateGardenRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(clientGardenService.createGarden(user.getId(), request));
    }

    @DeleteMapping("/gardens/{id}")
    public ResponseEntity<Void> deleteGarden(@AuthenticationPrincipal CustomUserDetails user,
                                             @PathVariable Long id) {
        clientGardenService.deleteGarden(id, user.getId());
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/gardens/{id}/zones")
    public List<ZoneTelemetryDto> listZones(@AuthenticationPrincipal CustomUserDetails user,
                                            @PathVariable Long id) {
        return clientGardenService.getZonesForGarden(id, user.getId());
    }

    @PostMapping("/gardens/{id}/zones")
    public ResponseEntity<ZoneTelemetryDto> createZone(@AuthenticationPrincipal CustomUserDetails user,
                                                       @PathVariable Long id,
                                                       @Valid @RequestBody CreateZoneRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(clientGardenService.createZone(id, user.getId(), request));
    }

    @PatchMapping("/zones/{zoneId}")
    public ZoneTelemetryDto updateZoneSettings(@AuthenticationPrincipal CustomUserDetails user,
                                               @PathVariable Long zoneId,
                                               @Valid @RequestBody UpdateZoneSettingsRequest request) {
        return clientGardenService.updateZoneSettings(zoneId, user.getId(), request);
    }

    @GetMapping("/dashboard/{gardenId}")
    public DashboardResponse getDashboard(@AuthenticationPrincipal CustomUserDetails user,
                                          @PathVariable Long gardenId) {
        return clientGardenService.getDashboard(gardenId, user.getId());
    }

    @PostMapping("/zones/{zoneId}/irrigate")
    public IrrigationLogDto irrigateZone(@AuthenticationPrincipal CustomUserDetails user,
                                         @PathVariable Long zoneId,
                                         @Valid @RequestBody(required = false) IrrigateRequest request) {
        int duration = request != null && request.durationSeconds() != null ? request.durationSeconds() : 60;
        return clientGardenService.irrigateZone(zoneId, user.getId(), duration);
    }

    @PatchMapping("/alerts/{alertId}/resolve")
    public AlertDto resolveAlert(@AuthenticationPrincipal CustomUserDetails user,
                                 @PathVariable Long alertId) {
        return clientGardenService.resolveAlert(alertId, user.getId());
    }

    @GetMapping("/water-report/{gardenId}")
    public WaterReportResponse getWaterReport(@AuthenticationPrincipal CustomUserDetails user,
                                              @PathVariable Long gardenId) {
        return clientGardenService.getWaterReport(gardenId, user.getId());
    }

    @GetMapping("/devices")
    public List<DeviceDto> listDevices(@AuthenticationPrincipal CustomUserDetails user) {
        return clientGardenService.getClientDevices(user.getId());
    }

    @PostMapping("/devices")
    public ResponseEntity<DeviceDto> addDevice(@AuthenticationPrincipal CustomUserDetails user,
                                               @Valid @RequestBody CreateClientDeviceRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(clientGardenService.addClientDevice(user.getId(), request));
    }

    @PostMapping("/garden-plants")
    public ResponseEntity<GardenPlantDto> addPlantToGarden(@AuthenticationPrincipal CustomUserDetails user,
                                                           @Valid @RequestBody AddGardenPlantRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(clientGardenService.addPlantToGarden(user.getId(), request));
    }

    @GetMapping("/gardener-requests")
    public List<GardenerRequestDto> listGardenerRequests(@AuthenticationPrincipal CustomUserDetails user) {
        return gardenerRequestService.listClientRequests(user.getId());
    }

    @PostMapping("/gardener-requests")
    public ResponseEntity<GardenerRequestDto> createGardenerRequest(@AuthenticationPrincipal CustomUserDetails user,
                                                                    @Valid @RequestBody CreateGardenerRequestDto request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(gardenerRequestService.createClientRequest(user.getId(), request));
    }
}
