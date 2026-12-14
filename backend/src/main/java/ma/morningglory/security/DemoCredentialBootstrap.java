package ma.morningglory.security;

import ma.morningglory.model.User;
import ma.morningglory.repository.UserRepository;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Component
public class DemoCredentialBootstrap implements ApplicationRunner {

    private static final String PREFIX = "BOOTSTRAP_BCRYPT_";

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;

    public DemoCredentialBootstrap(UserRepository userRepository, PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.passwordEncoder = passwordEncoder;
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
    }
}
