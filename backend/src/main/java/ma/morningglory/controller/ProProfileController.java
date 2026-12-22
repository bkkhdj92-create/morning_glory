package ma.morningglory.controller;

import jakarta.validation.Valid;
import ma.morningglory.dto.PlatformDtos.ProProfileDto;
import ma.morningglory.dto.PlatformDtos.UpdateProProfileRequest;
import ma.morningglory.security.CustomUserDetails;
import ma.morningglory.service.PlatformService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/pro")
@PreAuthorize("hasRole('PRO')")
public class ProProfileController {

    private final PlatformService platformService;

    public ProProfileController(PlatformService platformService) {
        this.platformService = platformService;
    }

    @GetMapping("/profile")
    public ProProfileDto getProfile(@AuthenticationPrincipal CustomUserDetails user) {
        return platformService.getProProfile(user.getId());
    }

    @PutMapping("/profile")
    public ProProfileDto updateProfile(@AuthenticationPrincipal CustomUserDetails user,
                                       @Valid @RequestBody UpdateProProfileRequest request) {
        return platformService.upsertProProfile(user.getId(), request);
    }
}
