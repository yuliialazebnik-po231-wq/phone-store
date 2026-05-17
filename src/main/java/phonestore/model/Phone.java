package phonestore.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.math.BigDecimal;

@Data
@NoArgsConstructor
@Entity
@Table(name = "phones")
public class Phone {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String brand;

    @Column(nullable = false)
    private String model;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal price;

    @Column
    private Integer stockQuantity;

    @Column
    private String imageUrl;

    @Column private String ram;
    @Column private String storage;
    @Column private String display;
    @Column private String camera;
    @Column private String battery;

    @Column
    private boolean active = true;

    public String getFullName() {
        return brand + " " + model;
    }
}