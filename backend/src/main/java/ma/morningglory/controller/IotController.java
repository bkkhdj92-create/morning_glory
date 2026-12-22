package ma.morningglory.controller;

import jakarta.validation.Valid;
import ma.morningglory.dto.IotDtos.CameraDiagnosisResponse;
import ma.morningglory.dto.IotDtos.IotIngestRequest;
import ma.morningglory.dto.IotDtos.IotIngestResponse;
import ma.morningglory.dto.IotDtos.SimulateScenarioRequest;
import ma.morningglory.model.enums.Role;
import ma.morningglory.security.CustomUserDetails;
import ma.morningglory.service.CameraAiService;
import ma.morningglory.service.IoTSimulatorService;
import ma.morningglory.service.IotRuleEngineService;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/api/iot")
public class IotController {

    private final IotRuleEngineService ruleEngineService;
    private final IoTSimulatorService simulatorService;
    private final CameraAiService cameraAiService;

    public IotController(IotRuleEngineService ruleEngineService,
                           IoTSimulatorService simulatorService,
                           CameraAiService cameraAiService) {
        this.ruleEngineService = ruleEngineService;
        this.simulatorService = simulatorService;
        this.cameraAiService = cameraAiService;
    }

    @PostMapping("/ingest")
    public ResponseEntity<IotIngestResponse> ingest(
            @RequestHeader(value = "X-Device-Key", required = false) String deviceKey,
            @Valid @RequestBody IotIngestRequest request) {
        return ResponseEntity.ok(ruleEngineService.ingestExternalReading(request, deviceKey));
    }

    @PostMapping("/simulate/scenario")
    public ResponseEntity<IotIngestResponse> simulateScenario(
            @AuthenticationPrincipal CustomUserDetails user,
            @Valid @RequestBody SimulateScenarioRequest request) {
        boolean isAdmin = user.getRole() == Role.ROLE_ADMIN;
        return ResponseEntity.ok(simulatorService.triggerScenario(request.zoneId(), user.getId(), isAdmin, request.scenario()));
    }

    @PostMapping(value = "/cameras/analyze", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    public ResponseEntity<CameraDiagnosisResponse> analyzeCameraFrame(
            @AuthenticationPrincipal CustomUserDetails user,
            @RequestParam("gardenId") Long gardenId,
            @RequestParam(value = "zoneId", required = false) Long zoneId,
            @RequestParam(value = "frameSource", required = false) String frameSource,
            @RequestPart(value = "image", required = false) MultipartFile image) {
        boolean isAdmin = user.getRole() == Role.ROLE_ADMIN;
        return ResponseEntity.ok(cameraAiService.analyzePlantImage(gardenId, zoneId, user.getId(), isAdmin, image, frameSource));
    }

    @GetMapping("/cameras/history")
    public ResponseEntity<java.util.List<java.util.Map<String, Object>>> getDiagnosisHistory(
            @AuthenticationPrincipal CustomUserDetails user) {
        return ResponseEntity.ok(cameraAiService.getDiagnosisHistory(user.getId()));
    }
}
