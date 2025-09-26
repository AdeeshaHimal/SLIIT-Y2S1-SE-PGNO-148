package com.example.secrud.dto;

import com.example.secrud.models.PaymentMethod;
import com.example.secrud.models.PaymentStatus;
import com.example.secrud.models.PaymentType;

public class PaymentDTOs {

    public static class CreatePaymentRequest {
        private Double paidAmount;
        private Long paidAt;
        private PaymentType paymentType;
        private PaymentMethod paymentMethod;
        private PaymentStatus status;
        private String paidBy;
        private String additionalNote;

        public CreatePaymentRequest() {}

        public Double getPaidAmount() { return paidAmount; }
        public void setPaidAmount(Double paidAmount) { this.paidAmount = paidAmount; }

        public Long getPaidAt() { return paidAt; }
        public void setPaidAt(Long paidAt) { this.paidAt = paidAt; }

        public PaymentType getPaymentType() { return paymentType; }
        public void setPaymentType(PaymentType paymentType) { this.paymentType = paymentType; }

        public PaymentMethod getPaymentMethod() { return paymentMethod; }
        public void setPaymentMethod(PaymentMethod paymentMethod) { this.paymentMethod = paymentMethod; }

        public PaymentStatus getStatus() { return status; }
        public void setStatus(PaymentStatus status) { this.status = status; }

        public String getPaidBy() { return paidBy; }
        public void setPaidBy(String paidBy) { this.paidBy = paidBy; }

        public String getAdditionalNote() { return additionalNote; }
        public void setAdditionalNote(String additionalNote) { this.additionalNote = additionalNote; }
    }

    public static class UpdatePaymentRequest {
        private Double paidAmount;
        private Long paidAt;
        private PaymentType paymentType;
        private PaymentMethod paymentMethod;
        private PaymentStatus status;
        private String paidBy;
        private String additionalNote;

        public UpdatePaymentRequest() {}

        public Double getPaidAmount() { return paidAmount; }
        public void setPaidAmount(Double paidAmount) { this.paidAmount = paidAmount; }

        public Long getPaidAt() { return paidAt; }
        public void setPaidAt(Long paidAt) { this.paidAt = paidAt; }

        public PaymentType getPaymentType() { return paymentType; }
        public void setPaymentType(PaymentType paymentType) { this.paymentType = paymentType; }

        public PaymentMethod getPaymentMethod() { return paymentMethod; }
        public void setPaymentMethod(PaymentMethod paymentMethod) { this.paymentMethod = paymentMethod; }

        public PaymentStatus getStatus() { return status; }
        public void setStatus(PaymentStatus status) { this.status = status; }

        public String getPaidBy() { return paidBy; }
        public void setPaidBy(String paidBy) { this.paidBy = paidBy; }

        public String getAdditionalNote() { return additionalNote; }
        public void setAdditionalNote(String additionalNote) { this.additionalNote = additionalNote; }
    }

    public static class PaymentResponse {
        private Long id;
        private Double paidAmount;
        private Long paidAt;
        private PaymentType paymentType;
        private PaymentMethod paymentMethod;
        private PaymentStatus status;
        private String paidBy;
        private String additionalNote;
        private Boolean deleteStatus;
        private String createdAt;
        private String updatedAt;

        public PaymentResponse() {}

        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public Double getPaidAmount() { return paidAmount; }
        public void setPaidAmount(Double paidAmount) { this.paidAmount = paidAmount; }

        public Long getPaidAt() { return paidAt; }
        public void setPaidAt(Long paidAt) { this.paidAt = paidAt; }

        public PaymentType getPaymentType() { return paymentType; }
        public void setPaymentType(PaymentType paymentType) { this.paymentType = paymentType; }

        public PaymentMethod getPaymentMethod() { return paymentMethod; }
        public void setPaymentMethod(PaymentMethod paymentMethod) { this.paymentMethod = paymentMethod; }

        public PaymentStatus getStatus() { return status; }
        public void setStatus(PaymentStatus status) { this.status = status; }

        public String getPaidBy() { return paidBy; }
        public void setPaidBy(String paidBy) { this.paidBy = paidBy; }

        public String getAdditionalNote() { return additionalNote; }
        public void setAdditionalNote(String additionalNote) { this.additionalNote = additionalNote; }

        public Boolean getDeleteStatus() { return deleteStatus; }
        public void setDeleteStatus(Boolean deleteStatus) { this.deleteStatus = deleteStatus; }

        public String getCreatedAt() { return createdAt; }
        public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }

        public String getUpdatedAt() { return updatedAt; }
        public void setUpdatedAt(String updatedAt) { this.updatedAt = updatedAt; }
    }

    public static class PaymentListItem {
        private Long id;
        private Double paidAmount;
        private String paidBy;
        private PaymentType paymentType;
        private PaymentMethod paymentMethod;
        private PaymentStatus status;
        private Long paidAt;
        private Boolean deleteStatus;

        public PaymentListItem() {}

        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }

        public Double getPaidAmount() { return paidAmount; }
        public void setPaidAmount(Double paidAmount) { this.paidAmount = paidAmount; }

        public String getPaidBy() { return paidBy; }
        public void setPaidBy(String paidBy) { this.paidBy = paidBy; }

        public PaymentType getPaymentType() { return paymentType; }
        public void setPaymentType(PaymentType paymentType) { this.paymentType = paymentType; }

        public PaymentMethod getPaymentMethod() { return paymentMethod; }
        public void setPaymentMethod(PaymentMethod paymentMethod) { this.paymentMethod = paymentMethod; }

        public PaymentStatus getStatus() { return status; }
        public void setStatus(PaymentStatus status) { this.status = status; }

        public Long getPaidAt() { return paidAt; }
        public void setPaidAt(Long paidAt) { this.paidAt = paidAt; }

        public Boolean getDeleteStatus() { return deleteStatus; }
        public void setDeleteStatus(Boolean deleteStatus) { this.deleteStatus = deleteStatus; }
    }
}