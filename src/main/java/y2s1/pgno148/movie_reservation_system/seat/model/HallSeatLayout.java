package y2s1.pgno148.movie_reservation_system.seat.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import java.util.List;

@Entity
@Table(name = "hall_seat_layout")
public class HallSeatLayout {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int layoutId;

    @NotBlank(message = "Layout name is required")
    private String layoutName;

    private String description;

    private int rows;

    private int columns;

    private int totalSeats;

    @OneToMany(mappedBy = "layout", cascade = CascadeType.ALL)
    private List<SeatCategory> seatCategories;

    // Getters and Setters
    public int getLayoutId() { return layoutId; }
    public void setLayoutId(int layoutId) { this.layoutId = layoutId; }

    public String getLayoutName() { return layoutName; }
    public void setLayoutName(String layoutName) { this.layoutName = layoutName; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public int getRows() { return rows; }
    public void setRows(int rows) { this.rows = rows; }

    public int getColumns() { return columns; }
    public void setColumns(int columns) { this.columns = columns; }

    public int getTotalSeats() { return totalSeats; }
    public void setTotalSeats(int totalSeats) { this.totalSeats = totalSeats; }

    public List<SeatCategory> getSeatCategories() { return seatCategories; }
    public void setSeatCategories(List<SeatCategory> seatCategories) { this.seatCategories = seatCategories; }
}




