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
import org.springframework.http.HttpStatus;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;

@Service
public class AuthService {

    private final UserRepository userRepository;
    private final GardenRepository gardenRepository;
    private final ZoneRepository zoneRepository;
    private final PasswordEncoder passwordEncoder;
    private final AuthenticationManager authenticationManager;
    private final JwtService jwtService;

    public AuthService(UserRepository userRepository,
                       GardenRepository gardenRepository,
                       ZoneRepository zoneRepository,
                       PasswordEncoder passwordEncoder,
                       AuthenticationManager authenticationManager,
                       JwtService jwtService) {
        this.userRepository = userRepository;
        this.gardenRepository = gardenRepository;
        this.zoneRepository = zoneRepository;
        this.passwordEncoder = passwordEncoder;
        this.authenticationManager = authenticationManager;
        this.jwtService = jwtService;
    }

    @Transactional
    public AuthResponse register(RegisterRequest request) {
        if (userRepository.existsByEmailIgnoreCase(request.email())) {
            throw new ApiException(HttpStatus.CONFLICT, "Un compte existe déjà avec cet email.");
        }

        User user = new User();
        user.setFullName(request.fullName().trim());
        user.setEmail(request.email().trim().toLowerCase());
        user.setPasswordHash(passwordEncoder.encode(request.password()));
        user.setPhone(request.phone());
        user.setCity(request.city() != null && !request.city().isBlank() ? request.city().trim() : "Tétouan");
        user.setRole(Role.ROLE_USER);
        user.setLanguagePref(request.languagePref() != null ? request.languagePref() : LanguagePref.FR);
        user.setEnabled(true);
        User savedUser = userRepository.save(user);

        // Crée un jardin initial prêt à l'emploi pour le nouvel utilisateur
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

        CustomUserDetails details = new CustomUserDetails(savedUser);
        String token = jwtService.generateToken(details);
        return new AuthResponse(token, savedUser.getRole(), savedUser.getFullName(), savedUser.getEmail(), savedUser.getLanguagePref());
    }

    public AuthResponse login(LoginRequest request) {
        Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(request.email().trim().toLowerCase(), request.password())
        );
        CustomUserDetails details = (CustomUserDetails) authentication.getPrincipal();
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
