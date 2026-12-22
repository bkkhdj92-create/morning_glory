package ma.morningglory.security;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.Date;
import java.util.Locale;
import java.util.Map;

@Service
public class JwtService {

    private static final int MIN_SECRET_BYTES = 32;
    private static final String BASE64_PREFIX = "base64:";

    private final SecretKey signingKey;
    private final long expirationMs;

    public JwtService(@Value("${app.jwt.secret:}") String secret,
                      @Value("${app.jwt.expiration-ms:86400000}") long expirationMs) {
        byte[] keyBytes = decodeAndValidateSecret(secret);
        this.signingKey = Keys.hmacShaKeyFor(keyBytes);
        this.expirationMs = expirationMs;
    }

    private byte[] decodeAndValidateSecret(String rawSecret) {
        if (rawSecret == null || rawSecret.isBlank()) {
            throw new IllegalStateException(
                    "Configuration JWT manquante : la variable d'environnement APP_JWT_SECRET (propriété app.jwt.secret) "
                            + "est absente ou vide. Définissez une clé aléatoire d'au moins 32 octets (256 bits) dans votre "
                            + "environnement PowerShell ou dans un fichier local '.env' non versionné (voir .env.example)."
            );
        }

        String trimmed = rawSecret.trim();
        if (trimmed.toLowerCase(Locale.ROOT).startsWith("change-me")) {
            throw new IllegalStateException(
                    "Configuration JWT invalide : APP_JWT_SECRET contient encore la valeur d'exemple ('change-me...'). "
                            + "Remplacez-la par une clé aléatoire d'au moins 32 octets (256 bits)."
            );
        }

        byte[] keyBytes;
        if (trimmed.startsWith(BASE64_PREFIX)) {
            String encoded = trimmed.substring(BASE64_PREFIX.length()).trim();
            if (encoded.isEmpty()) {
                throw new IllegalStateException(
                        "Configuration JWT invalide : APP_JWT_SECRET commence par 'base64:' mais ne contient aucune donnée."
                );
            }
            try {
                keyBytes = Base64.getDecoder().decode(encoded);
            } catch (IllegalArgumentException ex) {
                throw new IllegalStateException(
                        "Configuration JWT invalide : la valeur après 'base64:' dans APP_JWT_SECRET n'est pas un Base64 valide.",
                        ex
                );
            }
        } else {
            keyBytes = trimmed.getBytes(StandardCharsets.UTF_8);
        }

        if (keyBytes.length < MIN_SECRET_BYTES) {
            throw new IllegalStateException(
                    "Configuration JWT invalide : la clé décodée APP_JWT_SECRET fait " + keyBytes.length
                            + " octet(s), mais HS256 exige au moins " + MIN_SECRET_BYTES + " octets (256 bits)."
            );
        }

        return keyBytes;
    }

    public String generateToken(CustomUserDetails userDetails) {
        Date now = new Date();
        Date expiry = new Date(now.getTime() + expirationMs);
        return Jwts.builder()
                .subject(userDetails.getUsername())
                .claims(Map.of(
                        "uid", userDetails.getId(),
                        "role", userDetails.getRole().name()
                ))
                .issuedAt(now)
                .expiration(expiry)
                .signWith(signingKey)
                .compact();
    }

    public String extractEmail(String token) {
        return parseClaims(token).getSubject();
    }

    public boolean isTokenValid(String token, UserDetails userDetails) {
        Claims claims = parseClaims(token);
        String email = claims.getSubject();
        Date expiration = claims.getExpiration();
        return email != null
                && email.equalsIgnoreCase(userDetails.getUsername())
                && expiration != null
                && expiration.after(new Date());
    }

    private Claims parseClaims(String token) {
        return Jwts.parser()
                .verifyWith(signingKey)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }
}
