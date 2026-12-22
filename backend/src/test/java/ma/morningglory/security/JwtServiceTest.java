package ma.morningglory.security;

import ma.morningglory.model.User;
import ma.morningglory.model.enums.LanguagePref;
import ma.morningglory.model.enums.Role;
import org.junit.jupiter.api.Test;

import java.security.SecureRandom;
import java.util.Base64;

import static org.junit.jupiter.api.Assertions.*;

class JwtServiceTest {

    @Test
    void rejectsEmptyOrBlankSecret() {
        IllegalStateException empty = assertThrows(IllegalStateException.class, () -> new JwtService("", 60_000));
        assertTrue(empty.getMessage().contains("APP_JWT_SECRET"));
        assertThrows(IllegalStateException.class, () -> new JwtService("   ", 60_000));
    }

    @Test
    void rejectsPlaceholderSecret() {
        assertThrows(IllegalStateException.class,
                () -> new JwtService("change-me-with-at-least-64-random-characters-for-jwt-hs256", 60_000));
    }

    @Test
    void rejectsShortOrInvalidBase64Secret() {
        assertThrows(IllegalStateException.class, () -> new JwtService("short-key", 60_000));
        String shortB64 = "base64:" + Base64.getEncoder().encodeToString(new byte[16]);
        assertThrows(IllegalStateException.class, () -> new JwtService(shortB64, 60_000));
        assertThrows(IllegalStateException.class, () -> new JwtService("base64:!!!invalid!!!", 60_000));
    }

    @Test
    void acceptsValidSecretAndRoundTripsToken() {
        byte[] raw = new byte[48];
        new SecureRandom().nextBytes(raw);
        JwtService jwt = new JwtService("base64:" + Base64.getEncoder().encodeToString(raw), 60_000);

        User entity = new User();
        entity.setId(42L);
        entity.setFullName("Test Pro");
        entity.setEmail("test@morningglory.ma");
        entity.setPasswordHash("hash");
        entity.setRole(Role.ROLE_PRO);
        entity.setLanguagePref(LanguagePref.FR);
        entity.setEnabled(true);

        CustomUserDetails user = new CustomUserDetails(entity);
        String token = jwt.generateToken(user);

        assertEquals("test@morningglory.ma", jwt.extractEmail(token));
        assertTrue(jwt.isTokenValid(token, user));
    }
}
