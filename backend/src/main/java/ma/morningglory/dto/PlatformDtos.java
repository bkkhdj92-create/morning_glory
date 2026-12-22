package ma.morningglory.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.util.List;
import java.util.Map;

public class PlatformDtos {

    public record ServiceDto(
            Long id,
            String code,
            String nameFr,
            String nameAr,
            String nameEn,
            String descriptionFr,
            String descriptionAr,
            String descriptionEn,
            String targetAudience,
            String icon,
            boolean active,
            int sortOrder
    ) {}

    public record SaveServiceRequest(
            @NotBlank String code,
            @NotBlank String nameFr,
            @NotBlank String nameAr,
            @NotBlank String nameEn,
            @NotBlank String descriptionFr,
            @NotBlank String descriptionAr,
            @NotBlank String descriptionEn,
            @NotBlank @Pattern(regexp = "B2C|B2B|BOTH") String targetAudience,
            String icon,
            Boolean active,
            Integer sortOrder
    ) {}

    public record ProProfileDto(
            Long id,
            Long userId,
            String companyName,
            String activityType,
            Long regionId,
            String regionNameFr,
            Long cityId,
            String cityLabel,
            String phone,
            String website,
            String description,
            Instant updatedAt
    ) {}

    public record UpdateProProfileRequest(
            @NotBlank(message = "Le nom de l'entreprise est requis") String companyName,
            @NotBlank(message = "Le type d'activité est requis") String activityType,
            Long regionId,
            Long cityId,
            String cityLabel,
            String phone,
            String website,
            String description
    ) {}

    public record CreateServiceRequestDto(
            Long serviceId,
            Long gardenId,
            String projectType,
            @NotBlank(message = "Le titre du projet est requis") String title,
            String description,
            Long regionId,
            Long cityId,
            String locationDetail,
            String gardenDimensions,
            String needs,
            LocalDate preferredDate
    ) {}

    public record UpdateAdminServiceRequestDto(
            @NotBlank @Pattern(regexp = "PENDING|REVIEWING|ASSIGNED|IN_PROGRESS|COMPLETED|CANCELLED") String status,
            String assignedTeam,
            String adminNotes,
            String comment
    ) {}

    public record StatusHistoryEntryDto(
            Long id,
            String oldStatus,
            String newStatus,
            Long changedBy,
            String comment,
            Instant changedAt
    ) {}

    public record ServiceRequestDto(
            Long id,
            Long userId,
            String userFullName,
            String userEmail,
            String customerType,
            Long serviceId,
            String serviceCode,
            String serviceNameFr,
            Long gardenId,
            String projectType,
            String title,
            String description,
            Long regionId,
            String regionCode,
            String regionNameFr,
            Long cityId,
            String cityNameFr,
            String locationDetail,
            String gardenDimensions,
            String needs,
            LocalDate preferredDate,
            String status,
            String assignedTeam,
            String adminNotes,
            Instant createdAt,
            Instant updatedAt,
            List<StatusHistoryEntryDto> history
    ) {}

    public record PlantV2SummaryDto(
            Long id,
            String slug,
            String scientificName,
            String name,
            String nameFr,
            String nameAr,
            String nameEn,
            String description,
            String categoryCode,
            String categoryName,
            String waterNeed,
            String droughtTolerance,
            String saltTolerance,
            String sunLevel,
            boolean isIndoor,
            boolean isOutdoor,
            boolean isToxic,
            boolean isEndemicMorocco,
            String matureSizeLabel,
            BigDecimal idealTempMinC,
            BigDecimal idealTempMaxC,
            List<String> benefits,
            String maxPrecautionSeverity,
            int precautionCount,
            List<String> precautionTypes,
            String imageUrl,
            BigDecimal priceMad
    ) {}

    public record HealthPrecautionDto(
            Long id,
            String precautionType,
            String severity,
            String noteFr,
            String noteAr,
            String noteEn,
            String sourceCode,
            String sourceName,
            String verificationStatus
    ) {}

    public record RelatedPlantDto(
            Long id,
            String slug,
            String scientificName,
            String nameFr,
            String nameAr,
            String nameEn,
            String categoryCode,
            String waterNeed
    ) {}

    public record RegionPresenceDto(
            Long id,
            String code,
            String nameFr,
            String nameAr,
            String nameEn,
            String presence
    ) {}

    public record PlantExtrasDto(
            Long plantId,
            List<HealthPrecautionDto> precautions,
            List<String> benefits,
            List<RelatedPlantDto> relatedPlants,
            List<RegionPresenceDto> regions
    ) {}

    public record RegionSoilProfileDto(
            Long id,
            String soilCode,
            String soilNameFr,
            String soilNameAr,
            String soilNameEn,
            String dominance,
            String textureFr,
            String phNote,
            String drainageLevel,
            String salinityRisk,
            String amendmentsFr,
            String sourceCode,
            String verificationStatus
    ) {}

    public record RegionWaterProfileDto(
            String basinName,
            String waterStressLevel,
            String mainSourceFr,
            String irrigationQualityFr,
            String salinityHardnessLevel,
            String restrictionsFr,
            String savingMethodsFr,
            String treatedWaterReuseFr,
            String sourceCode,
            String verificationStatus
    ) {}

    public record RegionSummaryDto(
            Long id,
            String code,
            String nameFr,
            String nameAr,
            String nameEn,
            String capitalCity,
            String basinName,
            String waterStressLevel,
            String salinityHardnessLevel,
            int cityCount,
            int soilCount,
            String verificationStatus
    ) {}

    public record RegionCityDto(
            Long id,
            String slug,
            String nameFr,
            String nameAr,
            String nameEn,
            String climateZoneCode,
            String climateZoneNameFr,
            boolean isRegionalCapital,
            BigDecimal tempMinC,
            BigDecimal tempMaxC,
            BigDecimal rainfallMm
    ) {}

    public record RegionPlantAdviceDto(
            Long id,
            String slug,
            String scientificName,
            String nameFr,
            String nameAr,
            String nameEn,
            String waterNeed,
            String droughtTolerance,
            String saltTolerance,
            String reason
    ) {}

    public record RegionDetailDto(
            RegionSummaryDto region,
            RegionWaterProfileDto waterProfile,
            List<RegionSoilProfileDto> soilProfiles,
            List<RegionCityDto> cities,
            List<RegionPlantAdviceDto> recommendedPlants,
            List<RegionPlantAdviceDto> avoidPlants,
            Map<String, Object> computedCriteria
    ) {}
}
