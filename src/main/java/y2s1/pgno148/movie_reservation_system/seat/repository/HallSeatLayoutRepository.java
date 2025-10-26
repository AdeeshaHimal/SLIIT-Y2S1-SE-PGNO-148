package y2s1.pgno148.movie_reservation_system.seat.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import y2s1.pgno148.movie_reservation_system.seat.model.HallSeatLayout;

@Repository
public interface HallSeatLayoutRepository extends JpaRepository<HallSeatLayout, Integer> {
    // no extra methods needed now, JpaRepository provides CRUD methods
}
