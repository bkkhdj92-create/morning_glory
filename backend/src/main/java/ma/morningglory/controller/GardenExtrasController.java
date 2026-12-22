package ma.morningglory.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.Garden;
import ma.morningglory.model.Zone;
import ma.morningglory.model.enums.Role;
import ma.morningglory.repository.GardenPlantRepository;
import ma.morningglory.repository.GardenRepository;
import ma.morningglory.repository.ZoneRepository;
import ma.morningglory.security.CustomUserDetails;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/client")
@PreAuthorize("hasAnyRole('USER', 'PRO', 'ADMIN')")
public class GardenExtrasController {

    private final JdbcTemplate jdbc;
    private final GardenRepository gardenRepository;
    private final ZoneRepository zoneRepository;
    private final GardenPlantRepository gardenPlantRepository;
    private final ObjectMapper objectMapper;

    public GardenExtrasController(JdbcTemplate jdbc,
                                  GardenRepository gardenRepository,
                                  ZoneRepository zoneRepository,
                                  GardenPlantRepository gardenPlantRepository,
                                  ObjectMapper objectMapper) {
        this.jdbc = jdbc;
        this.gardenRepository = gardenRepository;
        this.zoneRepository = zoneRepository;
        this.gardenPlantRepository = gardenPlantRepository;
        this.objectMapper = objectMapper;
    }

    @PutMapping("/gardens/{id}")
    public ResponseEntity<Map<String, Object>> updateGarden(
            @AuthenticationPrincipal CustomUserDetails user,
            @PathVariable Long id,
            @RequestBody Map<String, Object> body) {
        Garden garden = requireOwner(id, user);
        if (body.get("name") != null && !String.valueOf(body.get("name")).isBlank()) {
            garden.setName(String.valueOf(body.get("name")).trim());
        }
        if (body.get("city") != null && !String.valueOf(body.get("city")).isBlank()) {
            garden.setCity(String.valueOf(body.get("city")).trim());
        }
        if (body.get("surfaceM2") != null) {
            garden.setSurfaceM2(new BigDecimal(String.valueOf(body.get("surfaceM2"))));
        }
        Garden saved = gardenRepository.save(garden);
        return ResponseEntity.ok(Map.of(
                "id", saved.getId(),
                "name", saved.getName(),
                "city", saved.getCity(),
                "surfaceM2", saved.getSurfaceM2()
        ));
    }

    @DeleteMapping("/zones/{zoneId}")
    public ResponseEntity<Void> deleteZone(@AuthenticationPrincipal CustomUserDetails user,
                                           @PathVariable Long zoneId) {
        Zone zone = zoneRepository.findByIdAndGardenUserId(zoneId, user.getId())
                .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Zone introuvable ou accès refusé."));
        zoneRepository.delete(zone);
        return ResponseEntity.noContent().build();
    }

    @DeleteMapping("/garden-plants/{id}")
    public ResponseEntity<Void> deleteGardenPlant(@AuthenticationPrincipal CustomUserDetails user,
                                                  @PathVariable Long id) {
        var gp = gardenPlantRepository.findById(id)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Plante introuvable dans le jardin."));
        if (!gp.getGarden().getUser().getId().equals(user.getId()) && user.getRole() != Role.ROLE_ADMIN) {
            throw new ApiException(HttpStatus.FORBIDDEN, "Accès refusé.");
        }
        gardenPlantRepository.delete(gp);
        return ResponseEntity.noContent().build();
    }

    @GetMapping("/garden-designs")
    public List<Map<String, Object>> listDesigns(@AuthenticationPrincipal CustomUserDetails user,
                                                 @RequestParam(required = false) Long gardenId) {
        if (gardenId != null) {
            requireOwner(gardenId, user);
            return jdbc.query("""
                SELECT gd.id, gd.garden_id, g.name AS garden_name, gd.name, gd.layout::text AS layout_json, gd.notes, gd.created_at, gd.updated_at
                  FROM garden_designs gd
                  JOIN gardens g ON g.id = gd.garden_id
                 WHERE gd.garden_id = ?
                 ORDER BY gd.updated_at DESC
                """, (rs, rn) -> mapDesignRow(rs), gardenId);
        }
        return jdbc.query("""
            SELECT gd.id, gd.garden_id, g.name AS garden_name, gd.name, gd.layout::text AS layout_json, gd.notes, gd.created_at, gd.updated_at
              FROM garden_designs gd
              JOIN gardens g ON g.id = gd.garden_id
             WHERE g.user_id = ?
             ORDER BY gd.updated_at DESC
            """, (rs, rn) -> mapDesignRow(rs), user.getId());
    }

    @PostMapping("/garden-designs")
    public ResponseEntity<Map<String, Object>> createDesign(@AuthenticationPrincipal CustomUserDetails user,
                                                            @RequestBody Map<String, Object> body) {
        if (body.get("gardenId") == null) {
            throw new ApiException(HttpStatus.BAD_REQUEST, "gardenId est requis.");
        }
        Long gardenId = Long.valueOf(String.valueOf(body.get("gardenId")));
        Garden garden = requireOwner(gardenId, user);
        String name = String.valueOf(body.getOrDefault("name", "Conception jardin")).trim();
        String notes = body.get("notes") != null ? String.valueOf(body.get("notes")) : null;
        String layoutJson = serializeLayout(body.get("layout"));

        Long id = jdbc.queryForObject("""
            INSERT INTO garden_designs (garden_id, name, layout, notes)
            VALUES (?, ?, ?::jsonb, ?)
            RETURNING id
            """, Long.class, garden.getId(), name, layoutJson, notes);

        return ResponseEntity.status(HttpStatus.CREATED).body(Map.of(
                "id", id,
                "gardenId", garden.getId(),
                "gardenName", garden.getName(),
                "name", name,
                "layout", body.getOrDefault("layout", Map.of()),
                "notes", notes == null ? "" : notes
        ));
    }

    @PutMapping("/garden-designs/{id}")
    public ResponseEntity<Map<String, Object>> updateDesign(@AuthenticationPrincipal CustomUserDetails user,
                                                            @PathVariable Long id,
                                                            @RequestBody Map<String, Object> body) {
        Integer count = jdbc.queryForObject("""
            SELECT COUNT(*) FROM garden_designs gd JOIN gardens g ON g.id = gd.garden_id
             WHERE gd.id = ? AND g.user_id = ?
            """, Integer.class, id, user.getId());
        if (count == null || count == 0) {
            throw new ApiException(HttpStatus.FORBIDDEN, "Conception introuvable ou accès refusé.");
        }
        String name = body.get("name") != null ? String.valueOf(body.get("name")).trim() : null;
        String notes = body.get("notes") != null ? String.valueOf(body.get("notes")) : null;
        String layoutJson = body.containsKey("layout") ? serializeLayout(body.get("layout")) : null;

        jdbc.update("""
            UPDATE garden_designs
               SET name = COALESCE(?, name),
                   layout = COALESCE(?::jsonb, layout),
                   notes = COALESCE(?, notes)
             WHERE id = ?
            """, name, layoutJson, notes, id);
        return ResponseEntity.ok(Map.of("id", id, "updated", true));
    }

    @DeleteMapping("/garden-designs/{id}")
    public ResponseEntity<Void> deleteDesign(@AuthenticationPrincipal CustomUserDetails user,
                                             @PathVariable Long id) {
        int rows = jdbc.update("""
            DELETE FROM garden_designs gd
             USING gardens g
             WHERE gd.garden_id = g.id AND gd.id = ? AND g.user_id = ?
            """, id, user.getId());
        if (rows == 0) {
            throw new ApiException(HttpStatus.FORBIDDEN, "Conception introuvable ou accès refusé.");
        }
        return ResponseEntity.noContent().build();
    }

    private Garden requireOwner(Long gardenId, CustomUserDetails user) {
        if (user.getRole() == Role.ROLE_ADMIN) {
            return gardenRepository.findById(gardenId)
                    .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Jardin introuvable."));
        }
        return gardenRepository.findByIdAndUserId(gardenId, user.getId())
                .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Jardin introuvable ou accès refusé."));
    }

    private Map<String, Object> mapDesignRow(java.sql.ResultSet rs) throws java.sql.SQLException {
        Map<String, Object> m = new LinkedHashMap<>();
        m.put("id", rs.getLong("id"));
        m.put("gardenId", rs.getLong("garden_id"));
        m.put("gardenName", rs.getString("garden_name"));
        m.put("name", rs.getString("name"));
        String json = rs.getString("layout_json");
        try {
            m.put("layout", objectMapper.readValue(json, Map.class));
        } catch (Exception e) {
            m.put("layout", Map.of());
        }
        m.put("notes", rs.getString("notes"));
        m.put("createdAt", rs.getTimestamp("created_at").toInstant().toString());
        m.put("updatedAt", rs.getTimestamp("updated_at").toInstant().toString());
        return m;
    }

    private String serializeLayout(Object layout) {
        try {
            return objectMapper.writeValueAsString(layout != null ? layout : Map.of());
        } catch (Exception e) {
            return "{}";
        }
    }
}
