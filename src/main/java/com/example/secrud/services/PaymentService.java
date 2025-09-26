package com.example.secrud.services;

import com.example.secrud.dto.PaymentDTOs;
import com.example.secrud.models.PaymentModel;
import com.example.secrud.models.PaymentMethod;
import com.example.secrud.models.PaymentStatus;
import com.example.secrud.models.PaymentType;
import com.example.secrud.repos.PaymentRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class PaymentService {

    @Autowired
    private PaymentRepo paymentRepo;

    public PaymentDTOs.PaymentResponse createPayment(PaymentDTOs.CreatePaymentRequest request) {
        if (request.getPaidAmount() == null || request.getPaidAmount() <= 0) {
            throw new IllegalArgumentException("Paid amount must be greater than zero");
        }
        if (request.getPaidAt() == null) {
            throw new IllegalArgumentException("Paid at timestamp is required");
        }
        if (request.getPaymentType() == null) {
            throw new IllegalArgumentException("Payment type is required");
        }
        if (request.getPaymentMethod() == null) {
            throw new IllegalArgumentException("Payment method is required");
        }
        if (request.getStatus() == null) {
            throw new IllegalArgumentException("Status is required");
        }
        if (request.getPaidBy() == null || request.getPaidBy().trim().isEmpty()) {
            throw new IllegalArgumentException("Paid by is required");
        }

        PaymentModel payment = new PaymentModel(
                request.getPaidAmount(),
                request.getPaidAt(),
                request.getPaymentType(),
                request.getPaymentMethod(),
                request.getStatus(),
                request.getPaidBy(),
                request.getAdditionalNote()
        );

        PaymentModel savedPayment = paymentRepo.save(payment);
        return convertToResponse(savedPayment);
    }

    public PaymentDTOs.PaymentResponse getPaymentById(Long id) {
        PaymentModel payment = paymentRepo.findByIdAndDeleteStatusFalse(id)
                .orElseThrow(() -> new RuntimeException("Payment not found with id: " + id));
        return convertToResponse(payment);
    }

    public List<PaymentDTOs.PaymentListItem> getAllPayments() {
        List<PaymentModel> payments = paymentRepo.findByDeleteStatusFalse();
        return payments.stream()
                .map(this::convertToListItem)
                .collect(Collectors.toList());
    }

    public List<PaymentDTOs.PaymentListItem> getPaymentsByPaidBy(String paidBy) {
        List<PaymentModel> payments = paymentRepo.findByPaidByAndDeleteStatusFalse(paidBy);
        return payments.stream()
                .map(this::convertToListItem)
                .collect(Collectors.toList());
    }

    public PaymentDTOs.PaymentResponse updatePayment(Long id, PaymentDTOs.UpdatePaymentRequest request) {
        PaymentModel payment = paymentRepo.findByIdAndDeleteStatusFalse(id)
                .orElseThrow(() -> new RuntimeException("Payment not found with id: " + id));

        if (request.getPaidAmount() != null) {
            if (request.getPaidAmount() <= 0) {
                throw new IllegalArgumentException("Paid amount must be greater than zero");
            }
            payment.setPaidAmount(request.getPaidAmount());
        }

        if (request.getPaidAt() != null) {
            payment.setPaidAt(request.getPaidAt());
        }

        if (request.getPaymentType() != null) {
            payment.setPaymentType(request.getPaymentType());
        }

        if (request.getPaymentMethod() != null) {
            payment.setPaymentMethod(request.getPaymentMethod());
        }

        if (request.getStatus() != null) {
            payment.setStatus(request.getStatus());
        }

        if (request.getPaidBy() != null && !request.getPaidBy().trim().isEmpty()) {
            payment.setPaidBy(request.getPaidBy());
        }

        if (request.getAdditionalNote() != null) {
            payment.setAdditionalNote(request.getAdditionalNote());
        }

        PaymentModel updatedPayment = paymentRepo.save(payment);
        return convertToResponse(updatedPayment);
    }

    public void deletePayment(Long id) {
        PaymentModel payment = paymentRepo.findByIdAndDeleteStatusFalse(id)
                .orElseThrow(() -> new RuntimeException("Payment not found with id: " + id));
        payment.setDeleteStatus(true);
        paymentRepo.save(payment);
    }

    private PaymentDTOs.PaymentResponse convertToResponse(PaymentModel payment) {
        PaymentDTOs.PaymentResponse response = new PaymentDTOs.PaymentResponse();
        response.setId(payment.getId());
        response.setPaidAmount(payment.getPaidAmount());
        response.setPaidAt(payment.getPaidAt());
        response.setPaymentType(payment.getPaymentType());
        response.setPaymentMethod(payment.getPaymentMethod());
        response.setStatus(payment.getStatus());
        response.setPaidBy(payment.getPaidBy());
        response.setAdditionalNote(payment.getAdditionalNote());
        response.setDeleteStatus(payment.getDeleteStatus());

        DateTimeFormatter formatter = DateTimeFormatter.ISO_LOCAL_DATE_TIME;
        response.setCreatedAt(payment.getCreatedAt().format(formatter));
        response.setUpdatedAt(payment.getUpdatedAt().format(formatter));

        return response;
    }

    private PaymentDTOs.PaymentListItem convertToListItem(PaymentModel payment) {
        PaymentDTOs.PaymentListItem item = new PaymentDTOs.PaymentListItem();
        item.setId(payment.getId());
        item.setPaidAmount(payment.getPaidAmount());
        item.setPaidBy(payment.getPaidBy());
        item.setPaymentType(payment.getPaymentType());
        item.setPaymentMethod(payment.getPaymentMethod());
        item.setStatus(payment.getStatus());
        item.setPaidAt(payment.getPaidAt());
        item.setDeleteStatus(payment.getDeleteStatus());
        return item;
    }
}