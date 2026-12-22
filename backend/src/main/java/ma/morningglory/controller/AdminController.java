package ma.morningglory.controller;

import jakarta.validation.Valid;
import ma.morningglory.dto.CatalogAndAdminDtos.*;
import ma.morningglory.dto.GardenDtos.DeviceDto;
import ma.morningglory.dto.IotDtos.CreateClientDeviceRequest;
import ma.morningglory.dto.IotDtos.UpdateDeviceRequest;
import ma.morningglory.service.AdminService;
import ma.morningglory.service.GardenerRequestService;
import ma.morningglory.service.PlantCatalogService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/admin")
@PreAuthorize("hasRole('ADMIN')")
public class AdminController {

    private final AdminService adminService;
    private final PlantCatalogService plantCatalogService;
    private final GardenerRequestService gardenerRequestService;
    private final ma.morningglory.service.BotanicalService botanicalService;
    private final ma.morningglory.service.PlatformService platformService;

    public AdminController(AdminService adminService,
                           PlantCatalogService plantCatalogService,
                           GardenerRequestService gardenerRequestService,
                           ma.morningglory.service.BotanicalService botanicalService,
                           ma.morningglory.service.PlatformService platformService) {
        this.adminService = adminService;
        this.plantCatalogService = plantCatalogService;
        this.gardenerRequestService = gardenerRequestService;
        this.botanicalService = botanicalService;
        this.platformService = platformService;
    }

    @GetMapping("/stats")
    public AdminStatsDto getStats() {
        return adminService.getStats();
    }

    @GetMapping("/extended-stats")
    public java.util.Map<String, Object> getExtendedStats() {
        return botanicalService.getExtendedStats();
    }

    @GetMapping("/diseases")
    public List<java.util.Map<String, Object>> listDiseases(@RequestParam(required = false) String q) {
        return botanicalService.listDiseases(q);
    }

    @PostMapping("/diseases")
    public ResponseEntity<java.util.Map<String, Object>> createDisease(@RequestBody java.util.Map<String, Object> body) {
        return ResponseEntity.status(HttpStatus.CREATED).body(botanicalService.createDisease(body));
    }

    @PutMapping("/diseases/{id}")
    public ResponseEntity<Void> updateDisease(@PathVariable Long id, @RequestBody java.util.Map<String, Object> body) {
        botanicalService.updateDisease(id, body);
        return ResponseEntity.ok().build();
    }

    @DeleteMapping("/diseases/{id}")
    public ResponseEntity<Void> deleteDisease(@PathVariable Long id) {
        botanicalService.deleteDisease(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/users")
    public List<AdminUserDto> listUsers() {
        return adminService.listUsers();
    }

    @PutMapping("/users/{id}")
    public AdminUserDto updateUser(@PathVariable Long id,
                                   @RequestBody UpdateAdminUserRequest request) {
        return adminService.updateUser(id, request);
    }

    @DeleteMapping("/users/{id}")
    public ResponseEntity<Void> deleteUser(@PathVariable Long id) {
        adminService.deleteUser(id);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/plants")
    public ResponseEntity<PlantDto> createPlant(@Valid @RequestBody SavePlantRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(plantCatalogService.createPlant(request));
    }

    @PutMapping("/plants/{id}")
    public PlantDto updatePlant(@PathVariable Long id,
                                @Valid @RequestBody SavePlantRequest request) {
        return plantCatalogService.updatePlant(id, request);
    }

    @DeleteMapping("/plants/{id}")
    public ResponseEntity<Void> deletePlant(@PathVariable Long id) {
        plantCatalogService.deletePlant(id);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/gardener-requests")
    public List<GardenerRequestDto> listGardenerRequests() {
        return gardenerRequestService.listAllAdminRequests();
    }

    @PutMapping("/gardener-requests/{id}")
    public GardenerRequestDto updateGardenerRequest(@PathVariable Long id,
                                                    @Valid @RequestBody UpdateGardenerRequestAdminDto request) {
        return gardenerRequestService.updateAdminRequest(id, request);
    }

    @GetMapping("/devices")
    public List<DeviceDto> listDevices() {
        return adminService.listAllDevices();
    }

    @PostMapping("/devices")
    public ResponseEntity<DeviceDto> createDevice(@Valid @RequestBody CreateClientDeviceRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(adminService.createAdminDevice(request));
    }

    @PutMapping("/devices/{id}")
    public DeviceDto updateDevice(@PathVariable Long id,
                                  @RequestBody UpdateDeviceRequest request) {
        return adminService.updateDevice(id, request);
    }

    @GetMapping("/service-requests")
    public List<ma.morningglory.dto.PlatformDtos.ServiceRequestDto> listServiceRequests(
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String region,
            @RequestParam(required = false) String customerType) {
        return platformService.listAdminRequests(status, region, customerType);
    }

    @PatchMapping("/service-requests/{id}")
    public ma.morningglory.dto.PlatformDtos.ServiceRequestDto updateServiceRequest(
            @org.springframework.security.core.annotation.AuthenticationPrincipal ma.morningglory.security.CustomUserDetails admin,
            @PathVariable Long id,
            @Valid @RequestBody ma.morningglory.dto.PlatformDtos.UpdateAdminServiceRequestDto request) {
        return platformService.updateAdminRequest(id, admin.getId(), request);
    }

    @GetMapping("/services")
    public List<ma.morningglory.dto.PlatformDtos.ServiceDto> listAdminServices() {
        return platformService.listServices(null, true);
    }

    @PostMapping("/services")
    public ResponseEntity<ma.morningglory.dto.PlatformDtos.ServiceDto> createService(
            @Valid @RequestBody ma.morningglory.dto.PlatformDtos.SaveServiceRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(platformService.createService(request));
    }

    @PutMapping("/services/{id}")
    public ma.morningglory.dto.PlatformDtos.ServiceDto updateService(
            @PathVariable Long id,
            @Valid @RequestBody ma.morningglory.dto.PlatformDtos.SaveServiceRequest request) {
        return platformService.updateService(id, request);
    }
}
