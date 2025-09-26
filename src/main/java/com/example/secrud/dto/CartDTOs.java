package com.example.secrud.dto;

import java.time.LocalDateTime;
import java.util.List;

public class CartDTOs {

    public static class CartResponse {
        private Long id;
        private String userEmail;
        private LocalDateTime createdAt;
        private LocalDateTime updatedAt;
        private List<CartItemResponse> items;

        public CartResponse() {}

        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }
        public String getUserEmail() { return userEmail; }
        public void setUserEmail(String userEmail) { this.userEmail = userEmail; }
        public LocalDateTime getCreatedAt() { return createdAt; }
        public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
        public LocalDateTime getUpdatedAt() { return updatedAt; }
        public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }
        public List<CartItemResponse> getItems() { return items; }
        public void setItems(List<CartItemResponse> items) { this.items = items; }
    }

    public static class CartItemResponse {
        private Long id;
        private Long foodId;
        private String foodName;
        private Double foodPrice;
        private String foodImageUrl;
        private Integer quantity;

        public CartItemResponse() {}

        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }
        public Long getFoodId() { return foodId; }
        public void setFoodId(Long foodId) { this.foodId = foodId; }
        public String getFoodName() { return foodName; }
        public void setFoodName(String foodName) { this.foodName = foodName; }
        public Double getFoodPrice() { return foodPrice; }
        public void setFoodPrice(Double foodPrice) { this.foodPrice = foodPrice; }
        public String getFoodImageUrl() { return foodImageUrl; }
        public void setFoodImageUrl(String foodImageUrl) { this.foodImageUrl = foodImageUrl; }
        public Integer getQuantity() { return quantity; }
        public void setQuantity(Integer quantity) { this.quantity = quantity; }
    }

    public static class AddItemRequest {
        private String userEmail;
        private Long foodId;
        private Integer quantity;

        public AddItemRequest() {}

        public String getUserEmail() { return userEmail; }
        public void setUserEmail(String userEmail) { this.userEmail = userEmail; }
        public Long getFoodId() { return foodId; }
        public void setFoodId(Long foodId) { this.foodId = foodId; }
        public Integer getQuantity() { return quantity; }
        public void setQuantity(Integer quantity) { this.quantity = quantity; }
    }

    public static class UpdateItemRequest {
        private Integer quantity;

        public UpdateItemRequest() {}

        public Integer getQuantity() { return quantity; }
        public void setQuantity(Integer quantity) { this.quantity = quantity; }
    }
}