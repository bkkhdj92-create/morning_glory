package ma.morningglory.service;

import ma.morningglory.dto.PlatformDtos.*;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.enums.Role;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

@Service
public class PlatformService {

    private final JdbcTemplate jdbc;

    public PlatformService(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    // ----------------- SERVICES -----------------

    public List<ServiceDto> listServices(String audience, boolean includeInactive) {
        StringBuilder sql = new StringBuilder("""
            SELECT id, code, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
                   target_audience, icon, active, sort_order
              FROM services
             WHERE 1=1
            """);
        List<Object> params = new ArrayList<>();
        if (!includeInactive) {
            sql.append(" AND active = TRUE");
        }
        if (audience != null && !audience.isBlank()) {
            String aud = audience.trim().toUpperCase(Locale.ROOT);
            if ("B2C".equals(aud) || "B2B".equals(aud)) {
                sql.append(" AND (target_audience = ? OR target_audience = 'BOTH')");
                params.add(aud);
            } else {
                sql.append(" AND target_audience = ?");
                params.add(aud);
            }
        }
        sql.append(" ORDER BY sort_order ASC, id ASC");
        return jdbc.query(sql.toString(), (rs, rn) -> mapService(rs), params.toArray());
    }

    @Transactional
    public ServiceDto createService(SaveServiceRequest req) {
        String code = req.code().trim().toUpperCase(Locale.ROOT);
        Integer exists = jdbc.queryForObject("SELECT COUNT(*) FROM services WHERE code = ?", Integer.class, code);
        if (exists != null && exists > 0) {
            throw new ApiException(HttpStatus.CONFLICT, "Un service existe déjà avec le code : " + code);
        }
        Long id = jdbc.queryForObject("""
            INSERT INTO services (code, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
                                  target_audience, icon, active, sort_order)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            RETURNING id
            """, Long.class,
                code,
                req.nameFr().trim(),
                req.nameAr().trim(),
                req.nameEn().trim(),
                req.descriptionFr().trim(),
                req.descriptionAr().trim(),
                req.descriptionEn().trim(),
                req.targetAudience().trim().toUpperCase(Locale.ROOT),
                req.icon() != null && !req.icon().isBlank() ? req.icon().trim() : "🌿",
                req.active() == null || req.active(),
                req.sortOrder() == null ? 0 : req.sortOrder()
        );
        return jdbc.queryForObject("""
            SELECT id, code, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
                   target_audience, icon, active, sort_order
              FROM services WHERE id = ?
            """, (rs, rn) -> mapService(rs), id);
    }

    @Transactional
    public ServiceDto updateService(Long id, SaveServiceRequest req) {
        int updated = jdbc.update("""
            UPDATE services
               SET code = ?,
                   name_fr = ?, name_ar = ?, name_en = ?,
                   description_fr = ?, description_ar = ?, description_en = ?,
                   target_audience = ?, icon = ?, active = ?, sort_order = ?
             WHERE id = ?
            """,
                req.code().trim().toUpperCase(Locale.ROOT),
                req.nameFr().trim(),
                req.nameAr().trim(),
                req.nameEn().trim(),
                req.descriptionFr().trim(),
                req.descriptionAr().trim(),
                req.descriptionEn().trim(),
                req.targetAudience().trim().toUpperCase(Locale.ROOT),
                req.icon() != null && !req.icon().isBlank() ? req.icon().trim() : "🌿",
                req.active() == null || req.active(),
                req.sortOrder() == null ? 0 : req.sortOrder(),
                id
        );
        if (updated == 0) {
            throw new ApiException(HttpStatus.NOT_FOUND, "Service introuvable.");
        }
        return jdbc.queryForObject("""
            SELECT id, code, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
                   target_audience, icon, active, sort_order
              FROM services WHERE id = ?
            """, (rs, rn) -> mapService(rs), id);
    }

    // ----------------- PRO PROFILE -----------------

    public ProProfileDto getProProfile(Long userId) {
        List<ProProfileDto> list = jdbc.query("""
            SELECT pp.id, pp.user_id, pp.company_name, pp.activity_type,
                   pp.region_id, r.name_fr AS region_name_fr,
                   pp.city_id, pp.city_label, pp.phone, pp.website, pp.description, pp.updated_at
              FROM professional_profiles pp
              LEFT JOIN regions r ON r.id = pp.region_id
             WHERE pp.user_id = ?
            """, (rs, rn) -> new ProProfileDto(
                rs.getLong("id"),
                rs.getLong("user_id"),
                rs.getString("company_name"),
                rs.getString("activity_type"),
                rs.getObject("region_id", Long.class),
                rs.getString("region_name_fr"),
                rs.getObject("city_id", Long.class),
                rs.getString("city_label"),
                rs.getString("phone"),
                rs.getString("website"),
                rs.getString("description"),
                rs.getTimestamp("updated_at") != null ? rs.getTimestamp("updated_at").toInstant() : null
        ), userId);
        if (list.isEmpty()) {
            throw new ApiException(HttpStatus.NOT_FOUND, "Profil professionnel introuvable.");
        }
        return list.get(0);
    }

    @Transactional
    public ProProfileDto upsertProProfile(Long userId, UpdateProProfileRequest req) {
        Integer count = jdbc.queryForObject(
                "SELECT COUNT(*) FROM professional_profiles WHERE user_id = ?",
                Integer.class, userId
        );
        if (count == null || count == 0) {
            jdbc.update("""
                INSERT INTO professional_profiles
                    (user_id, company_name, activity_type, region_id, city_id, city_label, phone, website, description)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                    userId,
                    req.companyName().trim(),
                    req.activityType().trim(),
                    req.regionId(),
                    req.cityId(),
                    req.cityLabel(),
                    req.phone(),
                    req.website(),
                    req.description()
            );
        } else {
            jdbc.update("""
                UPDATE professional_profiles
                   SET company_name = ?, activity_type = ?, region_id = ?, city_id = ?,
                       city_label = ?, phone = ?, website = ?, description = ?
                 WHERE user_id = ?
                """,
                    req.companyName().trim(),
                    req.activityType().trim(),
                    req.regionId(),
                    req.cityId(),
                    req.cityLabel(),
                    req.phone(),
                    req.website(),
                    req.description(),
                    userId
            );
        }
        return getProProfile(userId);
    }

    // ----------------- SERVICE REQUESTS -----------------

    @Transactional
    public ServiceRequestDto createRequest(Long userId, Role role, CreateServiceRequestDto req) {
        String customerType = role == Role.ROLE_PRO ? "B2B" : "B2C";
        Long id = jdbc.queryForObject("""
            INSERT INTO service_requests (
                user_id, customer_type, service_id, garden_id, project_type, title, description,
                region_id, city_id, location_detail, garden_dimensions, needs, preferred_date, status
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'PENDING')
            RETURNING id
            """, Long.class,
                userId,
                customerType,
                req.serviceId(),
                req.gardenId(),
                req.projectType() != null && !req.projectType().isBlank() ? req.projectType().trim() : "GARDEN_PROJECT",
                req.title().trim(),
                req.description(),
                req.regionId(),
                req.cityId(),
                req.locationDetail(),
                req.gardenDimensions(),
                req.needs(),
                req.preferredDate()
        );
        insertHistory(id, null, "PENDING", userId, "Création de la demande (" + customerType + ")");
        return findRequestById(id, true);
    }

    public List<ServiceRequestDto> listMyRequests(Long userId) {
        List<ServiceRequestDto> rows = jdbc.query(REQUEST_BASE_SQL + " WHERE sr.user_id = ? ORDER BY sr.created_at DESC",
                (rs, rn) -> mapRequest(rs, List.of()), userId);
        return rows.stream()
                .map(r -> withHistory(r, loadHistory(r.id())))
                .toList();
    }

    public ServiceRequestDto getMyRequest(Long id, Long userId, boolean isAdmin) {
        ServiceRequestDto dto = findRequestById(id, true);
        if (!isAdmin && !dto.userId().equals(userId)) {
            throw new ApiException(HttpStatus.FORBIDDEN, "Accès refusé à cette demande.");
        }
        return dto;
    }

    @Transactional
    public ServiceRequestDto cancelMyRequest(Long id, Long userId) {
        ServiceRequestDto existing = findRequestById(id, false);
        if (!existing.userId().equals(userId)) {
            throw new ApiException(HttpStatus.FORBIDDEN, "Accès refusé à cette demande.");
        }
        if ("COMPLETED".equals(existing.status()) || "CANCELLED".equals(existing.status())) {
            throw new ApiException(HttpStatus.BAD_REQUEST, "Cette demande ne peut plus être annulée.");
        }
        jdbc.update("UPDATE service_requests SET status = 'CANCELLED' WHERE id = ?", id);
        insertHistory(id, existing.status(), "CANCELLED", userId, "Annulée par l'utilisateur");
        return findRequestById(id, true);
    }

    public List<ServiceRequestDto> listAdminRequests(String status, String regionCode, String customerType) {
        StringBuilder sql = new StringBuilder(REQUEST_BASE_SQL).append(" WHERE 1=1");
        List<Object> params = new ArrayList<>();
        if (status != null && !status.isBlank()) {
            sql.append(" AND sr.status = ?");
            params.add(status.trim().toUpperCase(Locale.ROOT));
        }
        if (regionCode != null && !regionCode.isBlank()) {
            sql.append(" AND UPPER(r.code) = ?");
            params.add(regionCode.trim().toUpperCase(Locale.ROOT));
        }
        if (customerType != null && !customerType.isBlank()) {
            sql.append(" AND sr.customer_type = ?");
            params.add(customerType.trim().toUpperCase(Locale.ROOT));
        }
        sql.append(" ORDER BY sr.created_at DESC");
        List<ServiceRequestDto> rows = jdbc.query(sql.toString(), (rs, rn) -> mapRequest(rs, List.of()), params.toArray());
        return rows.stream()
                .map(r -> withHistory(r, loadHistory(r.id())))
                .toList();
    }

    @Transactional
    public ServiceRequestDto updateAdminRequest(Long id, Long adminUserId, UpdateAdminServiceRequestDto req) {
        ServiceRequestDto existing = findRequestById(id, false);
        String nextStatus = req.status().trim().toUpperCase(Locale.ROOT);
        jdbc.update("""
            UPDATE service_requests
               SET status = ?,
                   assigned_team = COALESCE(?, assigned_team),
                   admin_notes = COALESCE(?, admin_notes)
             WHERE id = ?
            """, nextStatus, req.assignedTeam(), req.adminNotes(), id);

        String histComment = (req.comment() != null && !req.comment().isBlank())
                ? req.comment().trim()
                : (req.adminNotes() != null && !req.adminNotes().isBlank() ? req.adminNotes().trim() : "Mise à jour admin");
        insertHistory(id, existing.status(), nextStatus, adminUserId, histComment);
        return findRequestById(id, true);
    }

    private void insertHistory(Long requestId, String oldStatus, String newStatus, Long changedBy, String comment) {
        jdbc.update("""
            INSERT INTO service_request_status_history (request_id, old_status, new_status, changed_by, comment)
            VALUES (?, ?, ?, ?, ?)
            """, requestId, oldStatus, newStatus, changedBy, comment);
    }

    private List<StatusHistoryEntryDto> loadHistory(Long requestId) {
        return jdbc.query("""
            SELECT id, old_status, new_status, changed_by, comment, changed_at
              FROM service_request_status_history
             WHERE request_id = ?
             ORDER BY changed_at DESC, id DESC
            """, (rs, rn) -> new StatusHistoryEntryDto(
                rs.getLong("id"),
                rs.getString("old_status"),
                rs.getString("new_status"),
                rs.getObject("changed_by", Long.class),
                rs.getString("comment"),
                rs.getTimestamp("changed_at").toInstant()
        ), requestId);
    }

    private ServiceRequestDto findRequestById(Long id, boolean includeHistory) {
        List<ServiceRequestDto> list = jdbc.query(REQUEST_BASE_SQL + " WHERE sr.id = ?",
                (rs, rn) -> mapRequest(rs, includeHistory ? loadHistory(id) : List.of()), id);
        if (list.isEmpty()) {
            throw new ApiException(HttpStatus.NOT_FOUND, "Demande introuvable.");
        }
        return list.get(0);
    }

    private ServiceDto mapService(ResultSet rs) throws SQLException {
        return new ServiceDto(
                rs.getLong("id"),
                rs.getString("code"),
                rs.getString("name_fr"),
                rs.getString("name_ar"),
                rs.getString("name_en"),
                rs.getString("description_fr"),
                rs.getString("description_ar"),
                rs.getString("description_en"),
                rs.getString("target_audience"),
                rs.getString("icon"),
                rs.getBoolean("active"),
                rs.getInt("sort_order")
        );
    }

    private ServiceRequestDto mapRequest(ResultSet rs, List<StatusHistoryEntryDto> history) throws SQLException {
        return new ServiceRequestDto(
                rs.getLong("id"),
                rs.getLong("user_id"),
                rs.getString("user_full_name"),
                rs.getString("user_email"),
                rs.getString("customer_type"),
                rs.getObject("service_id", Long.class),
                rs.getString("service_code"),
                rs.getString("service_name_fr"),
                rs.getObject("garden_id", Long.class),
                rs.getString("project_type"),
                rs.getString("title"),
                rs.getString("description"),
                rs.getObject("region_id", Long.class),
                rs.getString("region_code"),
                rs.getString("region_name_fr"),
                rs.getObject("city_id", Long.class),
                rs.getString("city_name_fr"),
                rs.getString("location_detail"),
                rs.getString("garden_dimensions"),
                rs.getString("needs"),
                rs.getDate("preferred_date") != null ? rs.getDate("preferred_date").toLocalDate() : null,
                rs.getString("status"),
                rs.getString("assigned_team"),
                rs.getString("admin_notes"),
                rs.getTimestamp("created_at").toInstant(),
                rs.getTimestamp("updated_at").toInstant(),
                history
        );
    }

    private ServiceRequestDto withHistory(ServiceRequestDto r, List<StatusHistoryEntryDto> history) {
        return new ServiceRequestDto(
                r.id(), r.userId(), r.userFullName(), r.userEmail(), r.customerType(),
                r.serviceId(), r.serviceCode(), r.serviceNameFr(), r.gardenId(),
                r.projectType(), r.title(), r.description(), r.regionId(), r.regionCode(), r.regionNameFr(),
                r.cityId(), r.cityNameFr(), r.locationDetail(), r.gardenDimensions(), r.needs(),
                r.preferredDate(), r.status(), r.assignedTeam(), r.adminNotes(),
                r.createdAt(), r.updatedAt(), history
        );
    }

    private static final String REQUEST_BASE_SQL = """
        SELECT sr.id, sr.user_id, u.full_name AS user_full_name, u.email AS user_email,
               sr.customer_type, sr.service_id, s.code AS service_code, s.name_fr AS service_name_fr,
               sr.garden_id, sr.project_type, sr.title, sr.description,
               sr.region_id, r.code AS region_code, r.name_fr AS region_name_fr,
               sr.city_id, c.name_fr AS city_name_fr,
               sr.location_detail, sr.garden_dimensions, sr.needs, sr.preferred_date,
               sr.status, sr.assigned_team, sr.admin_notes, sr.created_at, sr.updated_at
          FROM service_requests sr
          JOIN users u ON u.id = sr.user_id
          LEFT JOIN services s ON s.id = sr.service_id
          LEFT JOIN regions r ON r.id = sr.region_id
          LEFT JOIN cities c ON c.id = sr.city_id
        """;
}
