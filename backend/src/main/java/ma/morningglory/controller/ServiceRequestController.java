package ma.morningglory.controller;

import jakarta.validation.Valid;
import ma.morningglory.dto.PlatformDtos.CreateServiceRequestDto;
import ma.morningglory.dto.PlatformDtos.ServiceRequestDto;
import ma.morningglory.model.enums.Role;
import ma.morningglory.security.CustomUserDetails;
import ma.morningglory.service.PlatformService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/requests")
public class ServiceRequestController {

    private final PlatformService platformService;

    public ServiceRequestController(PlatformService platformService) {
        this.platformService = platformService;
    }

    @PostMapping
    public ResponseEntity<ServiceRequestDto> create(@AuthenticationPrincipal CustomUserDetails user,
                                                    @Valid @RequestBody CreateServiceRequestDto request) {
        return ResponseEntity.status(HttpStatus.CREATED)
                .body(platformService.createRequest(user.getId(), user.getRole(), request));
    }

    @GetMapping
    public List<ServiceRequestDto> listMine(@AuthenticationPrincipal CustomUserDetails user) {
        return platformService.listMyRequests(user.getId());
    }

    @GetMapping("/{id}")
    public ServiceRequestDto getOne(@AuthenticationPrincipal CustomUserDetails user,
                                    @PathVariable Long id) {
        boolean isAdmin = user.getRole() == Role.ROLE_ADMIN;
        return platformService.getMyRequest(id, user.getId(), isAdmin);
    }

    @PatchMapping("/{id}/cancel")
    public ServiceRequestDto cancel(@AuthenticationPrincipal CustomUserDetails user,
                                    @PathVariable Long id) {
        return platformService.cancelMyRequest(id, user.getId());
    }
}
