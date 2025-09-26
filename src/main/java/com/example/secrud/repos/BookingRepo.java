package com.example.secrud.repos;

import com.example.secrud.models.BookingModel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface BookingRepo extends JpaRepository<BookingModel, Long> {
    Optional<BookingModel> findByIdAndDeleteStatusFalse(Long id);
    List<BookingModel> findByBookedByAndDeleteStatusFalse(String bookedBy);
    List<BookingModel> findByDeleteStatusFalse();
}