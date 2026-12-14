package ma.morningglory.model;

import jakarta.persistence.*;

import java.math.BigDecimal;
import java.time.Instant;

@Entity
@Table(name = "sensor_readings")
public class SensorReading {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "device_id", nullable = false)
    private Device device;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "zone_id", nullable = false)
    private Zone zone;

    @Column(name = "soil_moisture_pct", precision = 5, scale = 2)
    private BigDecimal soilMoisturePct;

    @Column(name = "temperature_c", precision = 5, scale = 2)
    private BigDecimal temperatureC;

    @Column(name = "air_humidity_pct", precision = 5, scale = 2)
    private BigDecimal airHumidityPct;

    @Column(name = "water_flow_lpm", precision = 6, scale = 2)
    private BigDecimal waterFlowLpm = BigDecimal.ZERO;

    @Column(name = "recorded_at", nullable = false)
    private Instant recordedAt = Instant.now();

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Device getDevice() { return device; }
    public void setDevice(Device device) { this.device = device; }

    public Zone getZone() { return zone; }
    public void setZone(Zone zone) { this.zone = zone; }

    public BigDecimal getSoilMoisturePct() { return soilMoisturePct; }
    public void setSoilMoisturePct(BigDecimal soilMoisturePct) { this.soilMoisturePct = soilMoisturePct; }

    public BigDecimal getTemperatureC() { return temperatureC; }
    public void setTemperatureC(BigDecimal temperatureC) { this.temperatureC = temperatureC; }

    public BigDecimal getAirHumidityPct() { return airHumidityPct; }
    public void setAirHumidityPct(BigDecimal airHumidityPct) { this.airHumidityPct = airHumidityPct; }

    public BigDecimal getWaterFlowLpm() { return waterFlowLpm; }
    public void setWaterFlowLpm(BigDecimal waterFlowLpm) { this.waterFlowLpm = waterFlowLpm; }

    public Instant getRecordedAt() { return recordedAt; }
    public void setRecordedAt(Instant recordedAt) { this.recordedAt = recordedAt; }
}
