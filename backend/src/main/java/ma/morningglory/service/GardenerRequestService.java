package ma.morningglory.service;

import ma.morningglory.dto.CatalogAndAdminDtos.CreateGardenerRequestDto;
import ma.morningglory.dto.CatalogAndAdminDtos.GardenerRequestDto;
import ma.morningglory.dto.CatalogAndAdminDtos.UpdateGardenerRequestAdminDto;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.Garden;
import ma.morningglory.model.GardenerRequest;
import ma.morningglory.model.User;
import ma.morningglory.model.enums.RequestStatus;
import ma.morningglory.repository.GardenRepository;
import ma.morningglory.repository.GardenerRequestRepository;
import ma.morningglory.repository.UserRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class GardenerRequestService {

    private final GardenerRequestRepository gardenerRequestRepository;
    private final GardenRepository gardenRepository;
    private final UserRepository userRepository;

    public GardenerRequestService(GardenerRequestRepository gardenerRequestRepository,
                                  GardenRepository gardenRepository,
                                  UserRepository userRepository) {
        this.gardenerRequestRepository = gardenerRequestRepository;
        this.gardenRepository = gardenRepository;
        this.userRepository = userRepository;
    }

    @Transactional(readOnly = true)
    public List<GardenerRequestDto> listClientRequests(Long userId) {
        return gardenerRequestRepository.findByUserIdOrderByCreatedAtDesc(userId).stream()
                .map(this::toDto)
                .toList();
    }

    @Transactional
    public GardenerRequestDto createClientRequest(Long userId, CreateGardenerRequestDto req) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Utilisateur introuvable."));
        Garden garden = gardenRepository.findByIdAndUserId(req.gardenId(), userId)
                .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Jardin introuvable ou accès refusé."));

        GardenerRequest entity = new GardenerRequest();
        entity.setUser(user);
        entity.setGarden(garden);
        entity.setServiceType(req.serviceType());
        entity.setPreferredDate(req.preferredDate());
        entity.setNotes(req.notes());
        entity.setStatus(RequestStatus.PENDING);

        return toDto(gardenerRequestRepository.save(entity));
    }

    @Transactional(readOnly = true)
    public List<GardenerRequestDto> listAllAdminRequests() {
        return gardenerRequestRepository.findAllByOrderByCreatedAtDesc().stream()
                .map(this::toDto)
                .toList();
    }

    @Transactional
    public GardenerRequestDto updateAdminRequest(Long requestId, UpdateGardenerRequestAdminDto dto) {
        GardenerRequest entity = gardenerRequestRepository.findById(requestId)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Demande introuvable."));
        entity.setStatus(dto.status());
        if (dto.assignedGardenerName() != null) {
            entity.setAssignedGardenerName(dto.assignedGardenerName().trim());
        }
        return toDto(gardenerRequestRepository.save(entity));
    }

    private GardenerRequestDto toDto(GardenerRequest r) {
        return new GardenerRequestDto(
                r.getId(),
                r.getUser().getId(),
                r.getUser().getFullName(),
                r.getUser().getPhone(),
                r.getGarden().getId(),
                r.getGarden().getName(),
                r.getGarden().getCity(),
                r.getServiceType(),
                r.getPreferredDate(),
                r.getNotes(),
                r.getStatus(),
                r.getAssignedGardenerName(),
                r.getCreatedAt()
        );
    }
}
