package ma.morningglory.model;

import jakarta.persistence.*;
import ma.morningglory.model.enums.PlantCategory;
import ma.morningglory.model.enums.WaterNeed;

import java.math.BigDecimal;
import java.time.Instant;

@Entity
@Table(name = "plants_catalog")
public class PlantCatalog {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "name_fr", nullable = false, length = 150)
    private String nameFr;

    @Column(name = "name_ar", nullable = false, length = 150)
    private String nameAr;

    @Column(name = "scientific_name", nullable = false, length = 150)
    private String scientificName;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private PlantCategory category;

    @Enumerated(EnumType.STRING)
    @Column(name = "water_need", nullable = false, length = 20)
    private WaterNeed waterNeed;

    @Column(name = "sun_exposure", nullable = false, length = 100)
    private String sunExposure;

    @Column(name = "climate_suitability", nullable = false, length = 255)
    private String climateSuitability;

    @Column(nullable = false, columnDefinition = "TEXT")
    private String description;

    @Column(name = "care_tips", nullable = false, columnDefinition = "TEXT")
    private String careTips;

    @Column(name = "image_url", nullable = false, length = 500)
    private String imageUrl;

    @Column(name = "price_mad", nullable = false, precision = 10, scale = 2)
    private BigDecimal priceMad;

    @Column(name = "created_at", nullable = false, updatable = false)
    private Instant createdAt = Instant.now();

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNameFr() { return nameFr; }
    public void setNameFr(String nameFr) { this.nameFr = nameFr; }

    public String getNameAr() { return nameAr; }
    public void setNameAr(String nameAr) { this.nameAr = nameAr; }

    public String getScientificName() { return scientificName; }
    public void setScientificName(String scientificName) { this.scientificName = scientificName; }

    public PlantCategory getCategory() { return category; }
    public void setCategory(PlantCategory category) { this.category = category; }

    public WaterNeed getWaterNeed() { return waterNeed; }
    public void setWaterNeed(WaterNeed waterNeed) { this.waterNeed = waterNeed; }

    public String getSunExposure() { return sunExposure; }
    public void setSunExposure(String sunExposure) { this.sunExposure = sunExposure; }

    public String getClimateSuitability() { return climateSuitability; }
    public void setClimateSuitability(String climateSuitability) { this.climateSuitability = climateSuitability; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getCareTips() { return careTips; }
    public void setCareTips(String careTips) { this.careTips = careTips; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public BigDecimal getPriceMad() { return priceMad; }
    public void setPriceMad(BigDecimal priceMad) { this.priceMad = priceMad; }

    public Instant getCreatedAt() { return createdAt; }
    public void setCreatedAt(Instant createdAt) { this.createdAt = createdAt; }
}
