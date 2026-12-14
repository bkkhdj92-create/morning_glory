package ma.morningglory.model;

import jakarta.persistence.*;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "zones")
public class Zone {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "garden_id", nullable = false)
    private Garden garden;

    @Column(nullable = false, length = 150)
    private String name;

    @Column(name = "soil_type", nullable = false, length = 80)
    private String soilType = "Argilo-calcaire";

    @Column(name = "moisture_threshold", nullable = false, precision = 5, scale = 2)
    private BigDecimal moistureThreshold = BigDecimal.valueOf(30.0);

    @Column(name = "auto_irrigation_enabled", nullable = false)
    private boolean autoIrrigationEnabled = true;

    @Column(name = "created_at", nullable = false, updatable = false)
    private Instant createdAt = Instant.now();

    @OneToMany(mappedBy = "zone", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Device> devices = new ArrayList<>();

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Garden getGarden() { return garden; }
    public void setGarden(Garden garden) { this.garden = garden; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getSoilType() { return soilType; }
    public void setSoilType(String soilType) { this.soilType = soilType; }

    public BigDecimal getMoistureThreshold() { return moistureThreshold; }
    public void setMoistureThreshold(BigDecimal moistureThreshold) { this.moistureThreshold = moistureThreshold; }

    public boolean isAutoIrrigationEnabled() { return autoIrrigationEnabled; }
    public void setAutoIrrigationEnabled(boolean autoIrrigationEnabled) { this.autoIrrigationEnabled = autoIrrigationEnabled; }

    public Instant getCreatedAt() { return createdAt; }
    public void setCreatedAt(Instant createdAt) { this.createdAt = createdAt; }

    public List<Device> getDevices() { return devices; }
    public void setDevices(List<Device> devices) { this.devices = devices; }
}
