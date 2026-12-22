package ma.morningglory.controller;

import ma.morningglory.dto.PlatformDtos.ServiceDto;
import ma.morningglory.service.PlatformService;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/services")
public class ServiceController {

    private final PlatformService platformService;

    public ServiceController(PlatformService platformService) {
        this.platformService = platformService;
    }

    @GetMapping
    public List<ServiceDto> listServices(@RequestParam(required = false) String audience) {
        return platformService.listServices(audience, false);
    }
}
