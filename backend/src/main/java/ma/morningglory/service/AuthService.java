package ma.morningglory.service;

import ma.morningglory.dto.AuthDtos.AuthResponse;
import ma.morningglory.dto.AuthDtos.LoginRequest;
import ma.morningglory.dto.AuthDtos.RegisterRequest;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.Garden;
import ma.morningglory.model.User;
import ma.morningglory.model.Zone;
import ma.morningglory.model.enums.LanguagePref;
import ma.morningglory.model.enums.Role;
import ma.morningglory.repository.GardenRepository;
import ma.morningglory.repository.UserRepository;
import ma.morningglory.repository.ZoneRepository;
import ma.morningglory.security.CustomUserDetails;
import ma.morningglory.security.JwtService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.Locale;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final GardenRepository gardenRepository;
    private final ZoneRepository zoneRepository;
    private final PasswordEncoder passwordEncoder;
    private final AuthenticationManager authenticationManager;
    private final JwtService jwtService;
    private final JdbcTemplate jdbc;
    private final boolean demoMode;
    private final String demoAdminEmail;
    private final String demoClientEmail;
    private final String demoProEmail;

    public AuthService(UserRepository userRepository,
                       GardenRepository gardenRepository,
                       ZoneRepository zoneRepository,
                       PasswordEncoder passwordEncoder,
                       AuthenticationManager authenticationManager,
                       JwtService jwtService,
                       JdbcTemplate jdbc,
                       @Value("${app.demo-mode:false}") boolean demoMode,
                       @Value("${app.demo.admin-email:admin@morningglory.ma}") String demoAdminEmail,
                       @Value("${app.demo.client-email:client@morningglory.ma}") String demoClientEmail,
                       @Value("${app.demo.pro-email:pro@morningglory.ma}") String demoProEmail) {
        this.userRepository = userRepository;
        this.gardenRepository = gardenRepository;
        this.zoneRepository = zoneRepository;
        this.passwordEncoder = passwordEncoder;
        this.authenticationManager = authenticationManager;
        this.jwtService = jwtService;
        this.jdbc = jdbc;
        this.demoMode = demoMode;
        this.demoAdminEmail = demoAdminEmail;
        this.demoClientEmail = demoClientEmail;
        this.demoProEmail = demoProEmail;
    }

    public boolean isDemoMode() {
        return demoMode;
    }

    @Transactional
    public AuthResponse register(RegisterRequest request) {
        if (userRepository.existsByEmailIgnoreCase(request.email())) {
            throw new ApiException(HttpStatus.CONFLICT, "Un compte existe déjà avec cet email.");
        }

        String accountType = request.accountType() == null || request.accountType().isBlank()
                ? "USER"
                : request.accountType().trim().toUpperCase(Locale.ROOT);
        if (!"USER".equals(accountType) && !"PRO".equals(accountType)) {
            throw new ApiException(HttpStatus.BAD_REQUEST, "Type de compte invalide (attendu : USER ou PRO).");
        }

        boolean isPro = "PRO".equals(accountType);
        if (isPro && (request.companyName() == null || request.companyName().isBlank())) {
            throw new ApiException(HttpStatus.BAD_REQUEST, "Le nom de l'entreprise est obligatoire pour un compte professionnel.");
        }

        User user = new User();
        user.setFullName(request.fullName().trim());
        user.setEmail(request.email().trim().toLowerCase(Locale.ROOT));
        user.setPasswordHash(passwordEncoder.encode(request.password()));
        user.setPhone(request.phone());
        user.setCity(request.city() != null && !request.city().isBlank() ? request.city().trim() : "Tétouan");
        user.setRole(isPro ? Role.ROLE_PRO : Role.ROLE_USER);
        user.setLanguagePref(request.languagePref() != null ? request.languagePref() : LanguagePref.FR);
        user.setEnabled(true);
        User savedUser = userRepository.save(user);

        if (isPro) {
            jdbc.update("""
                INSERT INTO professional_profiles
                    (user_id, company_name, activity_type, region_id, city_id, city_label, phone, website, description)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                    savedUser.getId(),
                    request.companyName().trim(),
                    request.activityType() != null && !request.activityType().isBlank()
                            ? request.activityType().trim()
                            : "Entreprise de paysagisme",
                    request.regionId(),
                    request.cityId(),
                    savedUser.getCity(),
                    request.phone(),
                    request.website(),
                    request.companyDescription()
            );
        } else {
            // Crée un jardin initial prêt à l'emploi pour le nouvel utilisateur particulier (B2C)
            Garden starterGarden = new Garden();
            starterGarden.setUser(savedUser);
            starterGarden.setName("Mon Jardin - " + savedUser.getCity());
            starterGarden.setCity(savedUser.getCity());
            starterGarden.setSurfaceM2(BigDecimal.valueOf(120));
            Garden savedGarden = gardenRepository.save(starterGarden);

            Zone starterZone = new Zone();
            starterZone.setGarden(savedGarden);
            starterZone.setName("Zone 1 - Massif Principal");
            starterZone.setSoilType("Limoneux drainant");
            starterZone.setMoistureThreshold(BigDecimal.valueOf(30.0));
            starterZone.setAutoIrrigationEnabled(true);
            zoneRepository.save(starterZone);
        }

        CustomUserDetails details = new CustomUserDetails(savedUser);
        String token = jwtService.generateToken(details);
        return new AuthResponse(token, savedUser.getRole(), savedUser.getFullName(), savedUser.getEmail(), savedUser.getLanguagePref());
    }

    public AuthResponse login(LoginRequest request) {
        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(request.email().trim().toLowerCase(Locale.ROOT), request.password())
        );
        CustomUserDetails details = (CustomUserDetails) authentication.getPrincipal();
        String token = jwtService.generateToken(details);
        return new AuthResponse(token, details.getRole(), details.getFullName(), details.getUsername(), details.getLanguagePref());
    }

    public AuthResponse demoLogin(String requestedRole) {
        if (!demoMode) {
            throw new ApiException(HttpStatus.FORBIDDEN, "Le mode démonstration est désactivé sur ce serveur.");
        }
        String normalized = requestedRole == null ? "" : requestedRole.trim().toUpperCase(Locale.ROOT);
        String targetEmail = switch (normalized) {
            case "ADMIN", "ROLE_ADMIN" -> demoAdminEmail;
            case "PRO", "ROLE_PRO", "B2B" -> demoProEmail;
            case "USER", "ROLE_USER", "CLIENT", "B2C" -> demoClientEmail;
            default -> throw new ApiException(HttpStatus.BAD_REQUEST, "Rôle de démonstration invalide (USER, PRO ou ADMIN).");
        };

        User user = userRepository.findByEmailIgnoreCase(targetEmail)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Compte de démonstration non initialisé pour : " + normalized));
        if (!user.isEnabled()) {
            throw new ApiException(HttpStatus.FORBIDDEN, "Ce compte de démonstration est désactivé.");
        }
        CustomUserDetails details = new CustomUserDetails(user);
        String token = jwtService.generateToken(details);
        return new AuthResponse(token, details.getRole(), details.getFullName(), details.getUsername(), details.getLanguagePref());
    }

    @Transactional
    public LanguagePref updateLanguage(Long userId, LanguagePref languagePref) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Utilisateur introuvable."));
        user.setLanguagePref(languagePref != null ? languagePref : LanguagePref.FR);
        userRepository.save(user);
        return user.getLanguagePref();
    }
}
