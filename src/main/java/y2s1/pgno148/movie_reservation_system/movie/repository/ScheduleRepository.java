package y2s1.pgno148.movie_reservation_system.movie.repository;

import y2s1.pgno148.movie_reservation_system.movie.model.Schedule;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ScheduleRepository extends JpaRepository<Schedule, Integer> {
    List<Schedule> findByMovie_MovieId(int movieId);
}

