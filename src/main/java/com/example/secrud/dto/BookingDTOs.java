// com/example/secrud/dto/BookingDTOs.java
package com.example.secrud.dto;

import java.time.LocalDateTime;
import java.util.List;

public class BookingDTOs {

    // =============== CREATE ===============
    public static class CreateBookingRequest {
        private String bookedBy; // user email
        private String bookedMovieName;
        private Long bookedMovieId;
        private LocalDateTime bookingDate;
        private Integer numOfSeats;
        private Double totalAmount;

        // Constructors
        public CreateBookingRequest() {}

        // Getters and Setters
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
    }

    // =============== UPDATE ===============
    public static class UpdateBookingRequest {
        private String bookedMovieName;
        private Long bookedMovieId;
        private LocalDateTime bookingDate;
        private Integer numOfSeats;
        private Double totalAmount;
        // Note: bookedBy is not updatable (user identity)

        // Constructors
        public UpdateBookingRequest() {}

        // Getters and Setters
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
    }

    // =============== RESPONSE ===============
    public static class BookingResponse {
        private Long id;
        private String bookedBy;
        private String bookedMovieName;
        private Long bookedMovieId;
        private String bookingDate; // ISO string for frontend
        private Integer numOfSeats;
        private Double totalAmount;
        private Boolean deleteStatus;
        private String createdAt; // ISO string
        private String updatedAt; // ISO string

        // Constructors
        public BookingResponse() {}

        // Getters and Setters
        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public String getBookedBy() { return bookedBy; }
        public void setBookedBy(String bookedBy) { this.bookedBy = bookedBy; }

        public String getBookedMovieName() { return bookedMovieName; }
        public void setBookedMovieName(String bookedMovieName) { this.bookedMovieName = bookedMovieName; }

        public Long getBookedMovieId() { return bookedMovieId; }
        public void setBookedMovieId(Long bookedMovieId) { this.bookedMovieId = bookedMovieId; }

        public String getBookingDate() { return bookingDate; }
        public void setBookingDate(String bookingDate) { this.bookingDate = bookingDate; }

        public Integer getNumOfSeats() { return numOfSeats; }
        public void setNumOfSeats(Integer numOfSeats) { this.numOfSeats = numOfSeats; }

        public Double getTotalAmount() { return totalAmount; }
        public void setTotalAmount(Double totalAmount) { this.totalAmount = totalAmount; }

        public Boolean getDeleteStatus() { return deleteStatus; }
        public void setDeleteStatus(Boolean deleteStatus) { this.deleteStatus = deleteStatus; }

        public String getCreatedAt() { return createdAt; }
        public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }

        public String getUpdatedAt() { return updatedAt; }
        public void setUpdatedAt(String updatedAt) { this.updatedAt = updatedAt; }
    }

    // =============== LIST ITEM ===============
    public static class BookingListItem {
        private Long id;
        private String bookedBy;
        private String bookedMovieName;
        private Long bookedMovieId;
        private String bookingDate; // ISO string
        private Integer numOfSeats;
        private Double totalAmount;
        private Boolean deleteStatus;

        // Constructors
        public BookingListItem() {}

        // Getters and Setters
        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public String getBookedBy() { return bookedBy; }
        public void setBookedBy(String bookedBy) { this.bookedBy = bookedBy; }

        public String getBookedMovieName() { return bookedMovieName; }
        public void setBookedMovieName(String bookedMovieName) { this.bookedMovieName = bookedMovieName; }

        public Long getBookedMovieId() { return bookedMovieId; }
        public void setBookedMovieId(Long bookedMovieId) { this.bookedMovieId = bookedMovieId; }

        public String getBookingDate() { return bookingDate; }
        public void setBookingDate(String bookingDate) { this.bookingDate = bookingDate; }

        public Integer getNumOfSeats() { return numOfSeats; }
        public void setNumOfSeats(Integer numOfSeats) { this.numOfSeats = numOfSeats; }

        public Double getTotalAmount() { return totalAmount; }
        public void setTotalAmount(Double totalAmount) { this.totalAmount = totalAmount; }

        public Boolean getDeleteStatus() { return deleteStatus; }
        public void setDeleteStatus(Boolean deleteStatus) { this.deleteStatus = deleteStatus; }
    }
}