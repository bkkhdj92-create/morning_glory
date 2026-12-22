package ma.morningglory.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import ma.morningglory.model.enums.LanguagePref;
import ma.morningglory.model.enums.Role;

public class AuthDtos {

    public record RegisterRequest(
            @NotBlank(message = "Le nom complet est requis") String fullName,
            @NotBlank @Email(message = "Email invalide") String email,
            @NotBlank @Size(min = 6, message = "Mot de passe d'au moins 6 caractères") String password,
            String phone,
            String city,
            LanguagePref languagePref,
            String accountType,
            String companyName,
            String activityType,
            Long regionId,
            Long cityId,
            String website,
            String companyDescription
    ) {}

    public record LoginRequest(
            @NotBlank @Email String email,
            @NotBlank String password
    ) {}

    public record DemoLoginRequest(
            @NotBlank(message = "Le rôle de démonstration est requis") String role
    ) {}

    public record AuthConfigResponse(boolean demoMode) {}

    public record AuthResponse(
            String token,
            Role role,
            String fullName,
            String email,
            LanguagePref languagePref
    ) {}

    public record UpdateLanguageRequest(LanguagePref languagePref) {}
}
