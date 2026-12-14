package ma.morningglory.repository;

import ma.morningglory.model.PlantCatalog;
import ma.morningglory.model.enums.PlantCategory;
import ma.morningglory.model.enums.WaterNeed;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface PlantCatalogRepository extends JpaRepository<PlantCatalog, Long> {

    @Query("""
            SELECT p FROM PlantCatalog p
            WHERE (:category IS NULL OR p.category = :category)
              AND (:waterNeed IS NULL OR p.waterNeed = :waterNeed)
              AND (:q IS NULL OR :q = '' OR
                   LOWER(p.nameFr) LIKE LOWER(CONCAT('%', :q, '%')) OR
                   LOWER(p.nameAr) LIKE LOWER(CONCAT('%', :q, '%')) OR
                   LOWER(p.scientificName) LIKE LOWER(CONCAT('%', :q, '%')) OR
                   LOWER(p.climateSuitability) LIKE LOWER(CONCAT('%', :q, '%')))
            ORDER BY p.id ASC
            """)
    List<PlantCatalog> searchPlants(@Param("category") PlantCategory category,
                                    @Param("waterNeed") WaterNeed waterNeed,
                                    @Param("q") String q);
}
