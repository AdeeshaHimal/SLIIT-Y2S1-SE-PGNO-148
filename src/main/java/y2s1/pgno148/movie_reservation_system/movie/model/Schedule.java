package y2s1.pgno148.movie_reservation_system.movie.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import org.springframework.format.annotation.DateTimeFormat;
import y2s1.pgno148.movie_reservation_system.seat.model.HallSeatLayout;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.LocalDateTime; // <-- added for createdAt

@Entity
@Table(name = "Schedule")
public class Schedule {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int scheduleId;

    @ManyToOne
    @JoinColumn(name = "movie_id", nullable = false)
    @NotNull(message = "Movie must be selected")
    private Movie movie;

    @ManyToOne
    @JoinColumn(name = "layout_id", nullable = false)
    private HallSeatLayout layout;

    @DateTimeFormat(pattern = "yyyy-MM-dd")
    @NotNull(message = "Show date is required")
    private LocalDate showDate;

    @DateTimeFormat(pattern = "HH:mm")
    @NotNull(message = "Show time is required")
    private LocalTime showTime;

    @NotBlank(message = "Theater is required")
    private String theater;

    @NotBlank(message = "Experience is required")
    private String experience;

    // --- New field for tracking when schedule is created ---
    private LocalDateTime createdAt;

    @PrePersist
    public void prePersist() {
        if (createdAt == null) {
            createdAt = LocalDateTime.now();
        }
    }

    // Getter for sorting
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }

    // Getters and Setters
    public int getScheduleId() { return scheduleId; }
    public void setScheduleId(int scheduleId) { this.scheduleId = scheduleId; }

    public Movie getMovie() { return movie; }
    public void setMovie(Movie movie) { this.movie = movie; }

    public HallSeatLayout getLayout() { return layout; }
    public void setLayout(HallSeatLayout layout) { this.layout = layout; }

    public LocalDate getShowDate() { return showDate; }
    public void setShowDate(LocalDate showDate) { this.showDate = showDate; }

    public LocalTime getShowTime() { return showTime; }
    public void setShowTime(LocalTime showTime) { this.showTime = showTime; }

    public String getTheater() { return theater; }
    public void setTheater(String theater) { this.theater = theater; }

    public String getExperience() { return experience; }
    public void setExperience(String experience) { this.experience = experience; }
}
