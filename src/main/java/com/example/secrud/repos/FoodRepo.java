package com.example.secrud.repos;

import com.example.secrud.models.FoodModel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface FoodRepo extends JpaRepository<FoodModel, Long> {
    List<FoodModel> findByDeleteStatusFalse();
    Optional<FoodModel> findByIdAndDeleteStatusFalse(Long id);
    @Query("SELECT f FROM FoodModel f WHERE f.deleteStatus = false ORDER BY f.createdAt DESC")
    List<FoodModel> findAllActiveFoods();
}