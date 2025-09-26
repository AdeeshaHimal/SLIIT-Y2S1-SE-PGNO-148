package com.example.secrud.repos;

import com.example.secrud.models.CartModel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;

@Repository
public interface CartRepo extends JpaRepository<CartModel, Long> {
    Optional<CartModel> findByUserEmail(String userEmail);
}