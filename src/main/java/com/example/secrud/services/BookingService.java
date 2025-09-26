package com.example.secrud.services;

import com.example.secrud.dto.BookingDTOs;
import com.example.secrud.models.BookingModel;
import com.example.secrud.repos.BookingRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class BookingService {

    @Autowired
    private BookingRepo bookingRepo;

    public BookingDTOs.BookingResponse createBooking(BookingDTOs.CreateBookingRequest request) {
        validateCreateRequest(request);

        BookingModel booking = new BookingModel(
                request.getBookedBy(),
                request.getBookedMovieName(),
                request.getBookedMovieId(),
                request.getBookingDate(),
                request.getNumOfSeats(),
                request.getTotalAmount()
        );

        BookingModel savedBooking = bookingRepo.save(booking);
        return convertToResponse(savedBooking);
    }

    public BookingDTOs.BookingResponse getBookingById(Long id) {
        BookingModel booking = bookingRepo.findByIdAndDeleteStatusFalse(id)
                .orElseThrow(() -> new RuntimeException("Booking not found with id: " + id));
        return convertToResponse(booking);
    }

    public List<BookingDTOs.BookingListItem> getAllBookings() {
        List<BookingModel> bookings = bookingRepo.findByDeleteStatusFalse();
        return bookings.stream()
                .map(this::convertToListItem)
                .collect(Collectors.toList());
    }

    public List<BookingDTOs.BookingListItem> getBookingsByUser(String bookedBy) {
        List<BookingModel> bookings = bookingRepo.findByBookedByAndDeleteStatusFalse(bookedBy);
        return bookings.stream()
                .map(this::convertToListItem)
                .collect(Collectors.toList());
    }

    public BookingDTOs.BookingResponse updateBooking(Long id, BookingDTOs.UpdateBookingRequest request) {
        BookingModel booking = bookingRepo.findByIdAndDeleteStatusFalse(id)
                .orElseThrow(() -> new RuntimeException("Booking not found with id: " + id));

        validateUpdateRequest(request);

        // Update fields
        if (request.getBookedMovieName() != null) {
            booking.setBookedMovieName(request.getBookedMovieName());
        }
        if (request.getBookedMovieId() != null) {
            booking.setBookedMovieId(request.getBookedMovieId());
        }
        if (request.getBookingDate() != null) {
            booking.setBookingDate(request.getBookingDate());
        }
        if (request.getNumOfSeats() != null) {
            if (request.getNumOfSeats() <= 0) {
                throw new IllegalArgumentException("Number of seats must be greater than zero");
            }
            booking.setNumOfSeats(request.getNumOfSeats());
        }
        if (request.getTotalAmount() != null) {
            if (request.getTotalAmount() <= 0) {
                throw new IllegalArgumentException("Total amount must be greater than zero");
            }
            booking.setTotalAmount(request.getTotalAmount());
        }

        BookingModel updatedBooking = bookingRepo.save(booking);
        return convertToResponse(updatedBooking);
    }

    public void deleteBooking(Long id) {
        BookingModel booking = bookingRepo.findByIdAndDeleteStatusFalse(id)
                .orElseThrow(() -> new RuntimeException("Booking not found with id: " + id));
        booking.setDeleteStatus(true);
        bookingRepo.save(booking);
    }

    // =============== VALIDATION ===============
    private void validateCreateRequest(BookingDTOs.CreateBookingRequest request) {
        if (request.getBookedBy() == null || request.getBookedBy().trim().isEmpty()) {
            throw new IllegalArgumentException("Booked by (email) is required");
        }
        if (request.getBookedMovieName() == null || request.getBookedMovieName().trim().isEmpty()) {
            throw new IllegalArgumentException("Movie name is required");
        }
        if (request.getBookedMovieId() == null) {
            throw new IllegalArgumentException("Movie ID is required");
        }
        if (request.getBookingDate() == null) {
            throw new IllegalArgumentException("Booking date is required");
        }
        if (request.getNumOfSeats() == null || request.getNumOfSeats() <= 0) {
            throw new IllegalArgumentException("Number of seats must be greater than zero");
        }
        if (request.getTotalAmount() == null || request.getTotalAmount() <= 0) {
            throw new IllegalArgumentException("Total amount must be greater than zero");
        }
    }

    private void validateUpdateRequest(BookingDTOs.UpdateBookingRequest request) {
        if (request.getNumOfSeats() != null && request.getNumOfSeats() <= 0) {
            throw new IllegalArgumentException("Number of seats must be greater than zero");
        }
        if (request.getTotalAmount() != null && request.getTotalAmount() <= 0) {
            throw new IllegalArgumentException("Total amount must be greater than zero");
        }
    }

    // =============== CONVERTERS ===============
    private BookingDTOs.BookingResponse convertToResponse(BookingModel booking) {
        BookingDTOs.BookingResponse response = new BookingDTOs.BookingResponse();
        response.setId(booking.getId());
        response.setBookedBy(booking.getBookedBy());
        response.setBookedMovieName(booking.getBookedMovieName());
        response.setBookedMovieId(booking.getBookedMovieId());

        DateTimeFormatter formatter = DateTimeFormatter.ISO_LOCAL_DATE_TIME;
        response.setBookingDate(booking.getBookingDate().format(formatter));
        response.setNumOfSeats(booking.getNumOfSeats());
        response.setTotalAmount(booking.getTotalAmount());
        response.setDeleteStatus(booking.getDeleteStatus());
        response.setCreatedAt(booking.getCreatedAt().format(formatter));
        response.setUpdatedAt(booking.getUpdatedAt().format(formatter));

        return response;
    }

    private BookingDTOs.BookingListItem convertToListItem(BookingModel booking) {
        BookingDTOs.BookingListItem item = new BookingDTOs.BookingListItem();
        item.setId(booking.getId());
        item.setBookedBy(booking.getBookedBy());
        item.setBookedMovieName(booking.getBookedMovieName());
        item.setBookedMovieId(booking.getBookedMovieId());

        DateTimeFormatter formatter = DateTimeFormatter.ISO_LOCAL_DATE_TIME;
        item.setBookingDate(booking.getBookingDate().format(formatter));
        item.setNumOfSeats(booking.getNumOfSeats());
        item.setTotalAmount(booking.getTotalAmount());
        item.setDeleteStatus(booking.getDeleteStatus());

        return item;
    }
}