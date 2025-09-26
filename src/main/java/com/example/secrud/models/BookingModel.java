package com.example.secrud.models;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "bookings")
public class BookingModel {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "booked_by", nullable = false)
    private String bookedBy; // user email

    @Column(name = "booked_movie_name", nullable = false)
    private String bookedMovieName;

    @Column(name = "booked_movie_id", nullable = false)
    private Long bookedMovieId;

    @Column(name = "booking_date", nullable = false)
    private LocalDateTime bookingDate;

    @Column(name = "num_seats", nullable = false)
    private Integer numOfSeats;

    @Column(name = "total_amount", nullable = false)
    private Double totalAmount;

    @Column(name = "delete_status", nullable = false)
    private Boolean deleteStatus = false;

    @Column(name = "created_at", nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @Column(name = "updated_at", nullable = false)
    private LocalDateTime updatedAt;

    // Constructors
    public BookingModel() {}

    public BookingModel(String bookedBy, String bookedMovieName, Long bookedMovieId,
                        LocalDateTime bookingDate, Integer numOfSeats, Double totalAmount) {
        this.bookedBy = bookedBy;
        this.bookedMovieName = bookedMovieName;
        this.bookedMovieId = bookedMovieId;
        this.bookingDate = bookingDate;
        this.numOfSeats = numOfSeats;
        this.totalAmount = totalAmount;
        this.deleteStatus = false;
        this.createdAt = LocalDateTime.now();
        this.updatedAt = LocalDateTime.now();
    }

    // JPA Lifecycle callbacks
    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();
    }

    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getBookedBy() { return bookedBy; }
    public void setBookedBy(String bookedBy) { this.bookedBy = bookedBy; }

    public String getBookedMovieName() { return bookedMovieName; }
    public void setBookedMovieName(String bookedMovieName) { this.bookedMovieName = bookedMovieName; }

    public Long getBookedMovieId() { return bookedMovieId; }
    public void setBookedMovieId(Long bookedMovieId) { this.bookedMovieId = bookedMovieId; }

    public LocalDateTime getBookingDate() { return bookingDate; }
    public void setBookingDate(LocalDateTime bookingDate) { this.bookingDate = bookingDate; }

    public Integer getNumOfSeats() { return numOfSeats; }
    public void setNumOfSeats(Integer numOfSeats) { this.numOfSeats = numOfSeats; }

    public Double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(Double totalAmount) { this.totalAmount = totalAmount; }

    public Boolean getDeleteStatus() { return deleteStatus; }
    public void setDeleteStatus(Boolean deleteStatus) { this.deleteStatus = deleteStatus; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDateTime getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }
}