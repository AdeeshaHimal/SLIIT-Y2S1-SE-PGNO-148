package y2s1.pgno148.movie_reservation_system.food.repos;

import org.springframework.data.repository.query.Param;
import y2s1.pgno148.movie_reservation_system.food.models.FoodModel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface FoodRepo extends JpaRepository<FoodModel, Long> {
    List<FoodModel> findByNameContainingIgnoreCaseAndDeleteStatusFalse(@Param("name") String name);
    List<FoodModel> findByDeleteStatusFalse();
    Optional<FoodModel> findByIdAndDeleteStatusFalse(Long id);
    @Query("SELECT f FROM FoodModel f WHERE f.deleteStatus = false ORDER BY f.createdAt DESC")
    List<FoodModel> findAllActiveFoods();
}