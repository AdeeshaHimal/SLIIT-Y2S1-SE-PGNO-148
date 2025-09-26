package com.example.secrud.repos;

import com.example.secrud.models.PaymentModel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface PaymentRepo extends JpaRepository<PaymentModel, Long> {
    Optional<PaymentModel> findByIdAndDeleteStatusFalse(Long id);
    List<PaymentModel> findByDeleteStatusFalse();
    List<PaymentModel> findByPaidByAndDeleteStatusFalse(String paidBy);
}