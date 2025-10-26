package y2s1.pgno148.movie_reservation_system.seat.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import y2s1.pgno148.movie_reservation_system.seat.model.SeatCategory;
import java.util.List;

public interface SeatCategoryRepository extends JpaRepository<SeatCategory, Integer> {
    List<SeatCategory> findByLayout_LayoutId(int layoutId);
    void deleteByLayout_LayoutId(int layoutId);

}



