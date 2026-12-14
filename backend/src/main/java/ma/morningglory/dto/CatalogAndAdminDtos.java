package ma.morningglory.dto;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import ma.morningglory.model.enums.PlantCategory;
import ma.morningglory.model.enums.RequestStatus;
import ma.morningglory.model.enums.Role;
import ma.morningglory.model.enums.ServiceType;
import ma.morningglory.model.enums.WaterNeed;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;
import java.util.List;

public class CatalogAndAdminDtos {

    public record PlantDto(
            Long id,
            String nameFr,
            String nameAr,
            String scientificName,
            PlantCategory category,
            WaterNeed waterNeed,
            String sunExposure,
            String climateSuitability,
            String description,
            String careTips,
            String imageUrl,
            BigDecimal priceMad
    ) {}

    public record SavePlantRequest(
            @NotBlank String nameFr,
            @NotBlank String nameAr,
            @NotBlank String scientificName,
            @NotNull PlantCategory category,
            @NotNull WaterNeed waterNeed,
            @NotBlank String sunExposure,
            @NotBlank String climateSuitability,
            @NotBlank String description,
            @NotBlank String careTips,
            @NotBlank String imageUrl,
            @NotNull @DecimalMin("1.0") BigDecimal priceMad
    ) {}

    public record AddGardenPlantRequest(
            @NotNull Long gardenId,
            Long zoneId,
            @NotNull Long plantId,
            @Min(1) Integer quantity
    ) {}

    public record CreateGardenerRequestDto(
            @NotNull Long gardenId,
            @NotNull ServiceType serviceType,
            @NotNull LocalDate preferredDate,
            String notes
    ) {}

    public record UpdateGardenerRequestAdminDto(
            @NotNull RequestStatus status,
            String assignedGardenerName
    ) {}

    public record GardenerRequestDto(
            Long id,
            Long userId,
            String clientName,
            String clientPhone,
            Long gardenId,
            String gardenName,
            String gardenCity,
            ServiceType serviceType,
            LocalDate preferredDate,
            String notes,
            RequestStatus status,
            String assignedGardenerName,
            Instant createdAt
    ) {}

    public record ChatSendRequest(
            @NotBlank String message,
            Long gardenId
    ) {}

    public record ChatMessageDto(
            Long id,
            String sender,
            String messageText,
            Instant createdAt
    ) {}

    public record ChatReplyResponse(
            ChatMessageDto userMessage,
            ChatMessageDto botMessage,
            String gardenContextSummary,
            boolean suggestGardenerAction
    ) {}

    public record AdminStatsDto(
            long totalUsers,
            long totalGardens,
            long onlineDevices,
            long totalDevices,
            long criticalAlerts,
            long openAlerts,
            long pendingGardenerRequests,
            BigDecimal totalWaterManagedLiters,
            BigDecimal estimatedWaterSavedLiters,
            List<GrowthPointDto> growthSeries
    ) {}

    public record GrowthPointDto(
            String label,
            long gardens,
            BigDecimal litersSaved
    ) {}

    public record AdminUserDto(
            Long id,
            String fullName,
            String email,
            String phone,
            String city,
            Role role,
            boolean enabled,
            long gardenCount,
            Instant createdAt
    ) {}

    public record UpdateAdminUserRequest(
            Role role,
            Boolean enabled
    ) {}
}
