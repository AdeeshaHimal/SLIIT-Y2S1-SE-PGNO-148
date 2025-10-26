package y2s1.pgno148.movie_reservation_system.seat.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import y2s1.pgno148.movie_reservation_system.seat.model.CustomerSeat;

import java.util.List;

@Repository
public interface CustomerSeatRepository extends JpaRepository<CustomerSeat, Integer> {
    List<CustomerSeat> findByScheduleId(int scheduleId);
}
