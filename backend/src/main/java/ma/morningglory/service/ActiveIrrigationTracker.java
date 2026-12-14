package ma.morningglory.service;

import org.springframework.stereotype.Component;

import java.time.Instant;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

@Component
public class ActiveIrrigationTracker {

    private final Map<Long, Instant> activeUntilByZone = new ConcurrentHashMap<>();

    public void markIrrigating(Long zoneId, int durationSeconds) {
        activeUntilByZone.put(zoneId, Instant.now().plusSeconds(Math.max(durationSeconds, 10)));
    }

    public void clearIrrigating(Long zoneId) {
        activeUntilByZone.remove(zoneId);
    }

    public boolean isZoneIrrigating(Long zoneId) {
        Instant until = activeUntilByZone.get(zoneId);
        if (until == null) {
            return false;
        }
        if (until.isBefore(Instant.now())) {
            activeUntilByZone.remove(zoneId);
            return false;
        }
        return true;
    }
}
