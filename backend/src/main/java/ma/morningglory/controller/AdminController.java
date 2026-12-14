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

    public AdminController(AdminService adminService,
                           PlantCatalogService plantCatalogService,
                           GardenerRequestService gardenerRequestService) {
        this.adminService = adminService;
        this.plantCatalogService = plantCatalogService;
        this.gardenerRequestService = gardenerRequestService;
    }

    @GetMapping("/stats")
    public AdminStatsDto getStats() {
        return adminService.getStats();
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
}
