package y2s1.pgno148.movie_reservation_system.seat.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;

@Entity
@Table(name = "seat_category")
public class SeatCategory {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "category_id")
    private int categoryId;

    @NotBlank(message = "Category name is required")
    @Column(name = "category_name")
    private String categoryName; // e.g., VIP, Regular

    @Min(value = 0, message = "Price must be >= 0")
    @Column(name = "pricelkr")
    private double priceLKR;     // price in LKR

    @ManyToOne
    @JoinColumn(name = "layout_id")
    private HallSeatLayout layout;

    // Getters and Setters
    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }

    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }

    public double getPriceLKR() { return priceLKR; }
    public void setPriceLKR(double priceLKR) { this.priceLKR = priceLKR; }

    public HallSeatLayout getLayout() { return layout; }
    public void setLayout(HallSeatLayout layout) { this.layout = layout; }
}
