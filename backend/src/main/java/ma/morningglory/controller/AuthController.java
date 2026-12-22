package ma.morningglory.controller;

import jakarta.validation.Valid;
import ma.morningglory.dto.AuthDtos.AuthConfigResponse;
import ma.morningglory.dto.AuthDtos.AuthResponse;
import ma.morningglory.dto.AuthDtos.DemoLoginRequest;
import ma.morningglory.dto.AuthDtos.LoginRequest;
import ma.morningglory.dto.AuthDtos.RegisterRequest;
import ma.morningglory.dto.AuthDtos.UpdateLanguageRequest;
import ma.morningglory.model.enums.LanguagePref;
import ma.morningglory.security.CustomUserDetails;
import ma.morningglory.service.AuthService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @GetMapping("/config")
    public AuthConfigResponse config() {
        return new AuthConfigResponse(authService.isDemoMode());
    }

    @PostMapping("/demo-login")
    public ResponseEntity<AuthResponse> demoLogin(@Valid @RequestBody DemoLoginRequest request) {
        return ResponseEntity.ok(authService.demoLogin(request.role()));
    }

    @PostMapping("/register")
    public ResponseEntity<AuthResponse> register(@Valid @RequestBody RegisterRequest request) {
        return ResponseEntity.status(HttpStatus.CREATED).body(authService.register(request));
    }

    @PostMapping("/login")
    public ResponseEntity<AuthResponse> login(@Valid @RequestBody LoginRequest request) {
        return ResponseEntity.ok(authService.login(request));
    }

    @PatchMapping("/language")
    public ResponseEntity<Map<String, String>> updateLanguage(@AuthenticationPrincipal CustomUserDetails user,
                                                              @RequestBody UpdateLanguageRequest request) {
        LanguagePref updated = authService.updateLanguage(user.getId(), request.languagePref());
        return ResponseEntity.ok(Map.of("languagePref", updated.name()));
    }
}
