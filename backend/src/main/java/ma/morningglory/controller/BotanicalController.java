package ma.morningglory.controller;

import ma.morningglory.service.BotanicalService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/botanical")
public class BotanicalController {

    private final BotanicalService botanicalService;

    public BotanicalController(BotanicalService botanicalService) {
        this.botanicalService = botanicalService;
    }

    @GetMapping("/plants")
    public List<Map<String, Object>> listPlants(
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String waterNeed,
            @RequestParam(required = false) String sunLevel,
            @RequestParam(required = false) String q) {
        return botanicalService.listPlants(category, waterNeed, sunLevel, q);
    }

    @GetMapping("/plants/{id}")
    public ResponseEntity<Map<String, Object>> getPlantDetail(@PathVariable Long id) {
        Map<String, Object> detail = botanicalService.getPlantDetail(id);
        return detail != null ? ResponseEntity.ok(detail) : ResponseEntity.notFound().build();
    }

    @GetMapping("/categories")
    public List<Map<String, Object>> listCategories() {
        return botanicalService.listCategories();
    }

    @GetMapping("/cities")
    public List<Map<String, Object>> listCities() {
        return botanicalService.listCities();
    }

    @GetMapping("/soils")
    public List<Map<String, Object>> listSoils() {
        return botanicalService.listSoils();
    }

    @GetMapping("/diseases")
    public List<Map<String, Object>> listDiseases(@RequestParam(required = false) String q) {
        return botanicalService.listDiseases(q);
    }

    @GetMapping("/knowledge")
    public List<Map<String, Object>> listKnowledge(
            @RequestParam(required = false) String lang,
            @RequestParam(required = false) String q) {
        return botanicalService.listChatbotKnowledge(lang, q);
    }

    @GetMapping("/recommendations")
    public List<Map<String, Object>> recommend(
            @RequestParam String city,
            @RequestParam(required = false, defaultValue = "MEDIUM") String water,
            @RequestParam(required = false, defaultValue = "FULL_SUN") String sun,
            @RequestParam(required = false, defaultValue = "LOAMY") String soil,
            @RequestParam(required = false) String category,
            @RequestParam(required = false, defaultValue = "12") int limit) {
        return botanicalService.recommendPlants(city, water, sun, soil, category, limit);
    }

    @GetMapping("/ai-status")
    public List<Map<String, Object>> aiStatus() {
        return botanicalService.getAiModelsStatus();
    }

    @GetMapping("/v2/plants")
    public List<ma.morningglory.dto.PlatformDtos.PlantV2SummaryDto> listPlantsV2(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String region,
            @RequestParam(required = false) String soil,
            @RequestParam(required = false) String water,
            @RequestParam(required = false) String sun,
            @RequestParam(required = false) String benefit,
            @RequestParam(required = false) Boolean allergySafe,
            @RequestParam(required = false) Boolean kidsSafe,
            @RequestParam(required = false) Boolean petsSafe,
            @RequestParam(required = false, defaultValue = "FR") String lang) {
        return botanicalService.listPlantsV2(q, category, region, soil, water, sun, benefit, allergySafe, kidsSafe, petsSafe, lang);
    }

    @GetMapping("/v2/plants/{id}/extras")
    public ResponseEntity<ma.morningglory.dto.PlatformDtos.PlantExtrasDto> getPlantExtras(@PathVariable Long id) {
        var extras = botanicalService.getPlantExtras(id);
        return extras != null ? ResponseEntity.ok(extras) : ResponseEntity.notFound().build();
    }

    @GetMapping("/regions")
    public List<ma.morningglory.dto.PlatformDtos.RegionSummaryDto> listRegions() {
        return botanicalService.listRegions();
    }

    @GetMapping("/regions/{code}")
    public ResponseEntity<ma.morningglory.dto.PlatformDtos.RegionDetailDto> getRegionDetail(@PathVariable String code) {
        var detail = botanicalService.getRegionDetail(code);
        return detail != null ? ResponseEntity.ok(detail) : ResponseEntity.notFound().build();
    }
}
