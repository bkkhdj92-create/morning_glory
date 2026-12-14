package ma.morningglory.service;

import ma.morningglory.dto.CatalogAndAdminDtos.PlantDto;
import ma.morningglory.dto.CatalogAndAdminDtos.SavePlantRequest;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.PlantCatalog;
import ma.morningglory.model.enums.PlantCategory;
import ma.morningglory.model.enums.WaterNeed;
import ma.morningglory.repository.PlantCatalogRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class PlantCatalogService {

    private final PlantCatalogRepository plantCatalogRepository;

    public PlantCatalogService(PlantCatalogRepository plantCatalogRepository) {
        this.plantCatalogRepository = plantCatalogRepository;
    }

    @Transactional(readOnly = true)
    public List<PlantDto> listPlants(PlantCategory category, WaterNeed waterNeed, String query) {
        return plantCatalogRepository.searchPlants(category, waterNeed, query).stream()
                .map(this::toDto)
                .toList();
    }

    @Transactional(readOnly = true)
    public PlantDto getPlant(Long id) {
        PlantCatalog plant = plantCatalogRepository.findById(id)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Plante introuvable."));
        return toDto(plant);
    }

    @Transactional
    public PlantDto createPlant(SavePlantRequest req) {
        PlantCatalog plant = new PlantCatalog();
        apply(plant, req);
        return toDto(plantCatalogRepository.save(plant));
    }

    @Transactional
    public PlantDto updatePlant(Long id, SavePlantRequest req) {
        PlantCatalog plant = plantCatalogRepository.findById(id)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Plante introuvable."));
        apply(plant, req);
        return toDto(plantCatalogRepository.save(plant));
    }

    @Transactional
    public void deletePlant(Long id) {
        if (!plantCatalogRepository.existsById(id)) {
            throw new ApiException(HttpStatus.NOT_FOUND, "Plante introuvable.");
        }
        plantCatalogRepository.deleteById(id);
    }

    private void apply(PlantCatalog p, SavePlantRequest req) {
        p.setNameFr(req.nameFr().trim());
        p.setNameAr(req.nameAr().trim());
        p.setScientificName(req.scientificName().trim());
        p.setCategory(req.category());
        p.setWaterNeed(req.waterNeed());
        p.setSunExposure(req.sunExposure().trim());
        p.setClimateSuitability(req.climateSuitability().trim());
        p.setDescription(req.description().trim());
        p.setCareTips(req.careTips().trim());
        p.setImageUrl(req.imageUrl().trim());
        p.setPriceMad(req.priceMad());
    }

    private PlantDto toDto(PlantCatalog p) {
        return new PlantDto(
                p.getId(),
                p.getNameFr(),
                p.getNameAr(),
                p.getScientificName(),
                p.getCategory(),
                p.getWaterNeed(),
                p.getSunExposure(),
                p.getClimateSuitability(),
                p.getDescription(),
                p.getCareTips(),
                p.getImageUrl(),
                p.getPriceMad()
        );
    }
}
