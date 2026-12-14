package ma.morningglory.controller;

import ma.morningglory.dto.CatalogAndAdminDtos.PlantDto;
import ma.morningglory.model.enums.PlantCategory;
import ma.morningglory.model.enums.WaterNeed;
import ma.morningglory.service.PlantCatalogService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/plants")
public class PlantController {

    private final PlantCatalogService plantCatalogService;

    public PlantController(PlantCatalogService plantCatalogService) {
        this.plantCatalogService = plantCatalogService;
    }

    @GetMapping
    public List<PlantDto> listPlants(@RequestParam(required = false) PlantCategory category,
                                     @RequestParam(required = false) WaterNeed waterNeed,
                                     @RequestParam(required = false) String q) {
        return plantCatalogService.listPlants(category, waterNeed, q);
    }

    @GetMapping("/{id}")
    public PlantDto getPlant(@PathVariable Long id) {
        return plantCatalogService.getPlant(id);
    }
}
