package ma.morningglory.repository;

import ma.morningglory.model.GardenPlant;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface GardenPlantRepository extends JpaRepository<GardenPlant, Long> {
    List<GardenPlant> findByGardenIdOrderByPlantedAtDesc(Long gardenId);
}
