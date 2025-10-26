package y2s1.pgno148.movie_reservation_system.food.repos;

import y2s1.pgno148.movie_reservation_system.food.models.OrderModel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface OrderRepo extends JpaRepository<OrderModel, Long> {
    List<OrderModel> findByDeleteStatusFalse();
    Optional<OrderModel> findByIdAndDeleteStatusFalse(Long id);
    List<OrderModel> findByUserEmailAndDeleteStatusFalse(String userEmail);
    @Query("SELECT o FROM OrderModel o WHERE o.deleteStatus = false ORDER BY o.createdAt DESC")
    List<OrderModel> findAllActiveOrders();
}