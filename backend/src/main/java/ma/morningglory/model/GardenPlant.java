package ma.morningglory.model;

import jakarta.persistence.*;

import java.time.Instant;

@Entity
@Table(name = "garden_plants")
public class GardenPlant {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "garden_id", nullable = false)
    private Garden garden;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "zone_id")
    private Zone zone;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "plant_id", nullable = false)
    private PlantCatalog plant;

    @Column(nullable = false)
    private Integer quantity = 1;

    @Column(name = "planted_at", nullable = false, updatable = false)
    private Instant plantedAt = Instant.now();

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Garden getGarden() { return garden; }
    public void setGarden(Garden garden) { this.garden = garden; }

    public Zone getZone() { return zone; }
    public void setZone(Zone zone) { this.zone = zone; }

    public PlantCatalog getPlant() { return plant; }
    public void setPlant(PlantCatalog plant) { this.plant = plant; }

    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }

    public Instant getPlantedAt() { return plantedAt; }
    public void setPlantedAt(Instant plantedAt) { this.plantedAt = plantedAt; }
}
