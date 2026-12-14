package ma.morningglory.repository;

import ma.morningglory.model.IrrigationLog;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public interface IrrigationLogRepository extends JpaRepository<IrrigationLog, Long> {
    List<IrrigationLog> findByZoneGardenIdAndCreatedAtAfterOrderByCreatedAtDesc(Long gardenId, Instant since);
    List<IrrigationLog> findTop20ByZoneGardenIdOrderByCreatedAtDesc(Long gardenId);
    boolean existsByZoneIdAndCreatedAtAfter(Long zoneId, Instant since);

    @Query("SELECT COALESCE(SUM(l.waterUsedLiters), 0) FROM IrrigationLog l WHERE l.zone.garden.id = :gardenId AND l.createdAt >= :since")
    BigDecimal sumWaterUsedByGardenSince(@Param("gardenId") Long gardenId, @Param("since") Instant since);

    @Query("SELECT COALESCE(SUM(l.waterUsedLiters), 0) FROM IrrigationLog l")
    BigDecimal sumTotalWaterUsed();

    @Query(value = """
            SELECT CAST(l.created_at AS DATE) AS day,
                   z.name AS zone_name,
                   COALESCE(SUM(l.water_used_liters), 0) AS liters
            FROM irrigation_logs l
            JOIN zones z ON z.id = l.zone_id
            WHERE z.garden_id = :gardenId AND l.created_at >= :since
            GROUP BY CAST(l.created_at AS DATE), z.name
            ORDER BY day ASC
            """, nativeQuery = true)
    List<Object[]> aggregateDailyWaterByGarden(@Param("gardenId") Long gardenId, @Param("since") Instant since);
}
