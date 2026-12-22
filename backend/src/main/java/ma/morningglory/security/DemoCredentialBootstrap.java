package ma.morningglory.security;

import ma.morningglory.model.User;
import ma.morningglory.model.enums.LanguagePref;
import ma.morningglory.model.enums.Role;
import ma.morningglory.repository.UserRepository;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Locale;

@Component
public class DemoCredentialBootstrap implements ApplicationRunner {

    private static final String PREFIX = "BOOTSTRAP_BCRYPT_";

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JdbcTemplate jdbc;
    private final boolean demoMode;
    private final String proEmail;
    private final String proPassword;

    public DemoCredentialBootstrap(UserRepository userRepository,
                                   PasswordEncoder passwordEncoder,
                                   JdbcTemplate jdbc,
                                   @Value("${app.demo-mode:false}") boolean demoMode,
                                   @Value("${app.demo.pro-email:pro@morningglory.ma}") String proEmail,
                                   @Value("${app.demo.pro-password:}") String proPassword) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
        this.jdbc = jdbc;
        this.demoMode = demoMode;
        this.proEmail = proEmail;
        this.proPassword = proPassword;
    }

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        List<User> users = userRepository.findAll();
        for (User user : users) {
            if (user.getPasswordHash() != null && user.getPasswordHash().startsWith(PREFIX)) {
                String rawPassword = user.getPasswordHash().substring(PREFIX.length());
                user.setPasswordHash(passwordEncoder.encode(rawPassword));
                userRepository.save(user);
            }
        }

        if (demoMode && proEmail != null && !proEmail.isBlank() && proPassword != null && !proPassword.isBlank()) {
            User proUser = userRepository.findByEmailIgnoreCase(proEmail.trim()).orElseGet(() -> {
                User u = new User();
                u.setFullName("Atelier Paysage Démo");
                u.setEmail(proEmail.trim().toLowerCase(Locale.ROOT));
                u.setPasswordHash(passwordEncoder.encode(proPassword));
                u.setCity("Casablanca");
                u.setRole(Role.ROLE_PRO);
                u.setLanguagePref(LanguagePref.FR);
                u.setEnabled(true);
                return userRepository.save(u);
            });

            Integer profileCount = jdbc.queryForObject(
                    "SELECT COUNT(*) FROM professional_profiles WHERE user_id = ?",
                    Integer.class, proUser.getId()
            );
            if (profileCount == null || profileCount == 0) {
                jdbc.update("""
                    INSERT INTO professional_profiles (user_id, company_name, activity_type, city_label, description)
                    VALUES (?, ?, ?, ?, ?)
                    """,
                        proUser.getId(),
                        "Atelier Paysage Démo",
                        "Entreprise de paysagisme",
                        proUser.getCity(),
                        "Compte professionnel de démonstration pour collaborer avec Morning Glory."
                );
            }
        }
    }
}
