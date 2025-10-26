package y2s1.pgno148.movie_reservation_system.food.dto;

import y2s1.pgno148.movie_reservation_system.food.models.OrderStatus;

import java.time.LocalDateTime;
import java.util.List;

public class OrderDTOs {

    public static class CreateOrderRequest {
        private String userEmail;
        private String address;
        private OrderStatus orderStatus = OrderStatus.PENDING;
        private String contactName;
        private String contactNumber;
        private String deliveryMethod;
        private List<OrderItemRequest> items;

        public CreateOrderRequest() {}

        public String getUserEmail() { return userEmail; }
        public void setUserEmail(String userEmail) { this.userEmail = userEmail; }
        public String getAddress() { return address; }
        public void setAddress(String address) { this.address = address; }
        public String getContactName() { return contactName; }
        public void setContactName(String contactName) { this.contactName = contactName; }
        public String getContactNumber() { return contactNumber; }
        public void setContactNumber(String contactNumber) { this.contactNumber = contactNumber; }
        public String getDeliveryMethod() { return deliveryMethod; }
        public void setDeliveryMethod(String deliveryMethod) { this.deliveryMethod = deliveryMethod; }
        public List<OrderItemRequest> getItems() { return items; }
        public void setItems(List<OrderItemRequest> items) { this.items = items; }

        public OrderStatus getOrderStatus() { return orderStatus; }
        public void setOrderStatus(OrderStatus orderStatus) { this.orderStatus = orderStatus; }
    }

    public static class OrderItemRequest {
        private Long foodId;
        private Integer quantity;

        public OrderItemRequest() {}

        public Long getFoodId() { return foodId; }
        public void setFoodId(Long foodId) { this.foodId = foodId; }
        public Integer getQuantity() { return quantity; }
        public void setQuantity(Integer quantity) { this.quantity = quantity; }
    }

    public static class OrderResponse {
        private Long id;
        private String userEmail;

        private OrderStatus orderStatus;
        private String address;
        private String contactName;
        private String contactNumber;
        private String deliveryMethod;
        private Double totalBill;
        private LocalDateTime createdAt;
        private LocalDateTime updatedAt;
        private List<OrderItemResponse> items;

        public OrderResponse() {}

        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }
        public String getUserEmail() { return userEmail; }
        public void setUserEmail(String userEmail) { this.userEmail = userEmail; }

        public OrderStatus getOrderStatus() { return orderStatus; }
        public void setOrderStatus(OrderStatus orderStatus) { this.orderStatus = orderStatus; }
        public String getAddress() { return address; }
        public void setAddress(String address) { this.address = address; }
        public String getContactName() { return contactName; }
        public void setContactName(String contactName) { this.contactName = contactName; }
        public String getContactNumber() { return contactNumber; }
        public void setContactNumber(String contactNumber) { this.contactNumber = contactNumber; }
        public String getDeliveryMethod() { return deliveryMethod; }
        public void setDeliveryMethod(String deliveryMethod) { this.deliveryMethod = deliveryMethod; }
        public Double getTotalBill() { return totalBill; }
        public void setTotalBill(Double totalBill) { this.totalBill = totalBill; }
        public LocalDateTime getCreatedAt() { return createdAt; }
        public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
        public LocalDateTime getUpdatedAt() { return updatedAt; }
        public void setUpdatedAt(LocalDateTime updatedAt) { this.updatedAt = updatedAt; }
        public List<OrderItemResponse> getItems() { return items; }
        public void setItems(List<OrderItemResponse> items) { this.items = items; }
    }

    public static class OrderItemResponse {
        private Long id;
        private Long foodId;
        private String foodName;
        private String foodImageUrl;
        private Integer quantity;
        private Double unitPrice;

        public OrderItemResponse() {}

        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }
        public Long getFoodId() { return foodId; }
        public void setFoodId(Long foodId) { this.foodId = foodId; }
        public String getFoodName() { return foodName; }
        public void setFoodName(String foodName) { this.foodName = foodName; }
        public String getFoodImageUrl() { return foodImageUrl; }
        public void setFoodImageUrl(String foodImageUrl) { this.foodImageUrl = foodImageUrl; }
        public Integer getQuantity() { return quantity; }
        public void setQuantity(Integer quantity) { this.quantity = quantity; }
        public Double getUnitPrice() { return unitPrice; }
        public void setUnitPrice(Double unitPrice) { this.unitPrice = unitPrice; }
    }

    public static class OrderListItem {
        private Long id;
        private String userEmail;
        private String contactName;
        private String deliveryMethod;
        private Double totalBill;
        private LocalDateTime createdAt;
        private OrderStatus orderStatus;
        public OrderListItem() {}

        public OrderStatus getOrderStatus() { return orderStatus; }
        public void setOrderStatus(OrderStatus orderStatus) { this.orderStatus = orderStatus; }

        public Long getId() { return id; }
        public void setId(Long id) { this.id = id; }
        public String getUserEmail() { return userEmail; }
        public void setUserEmail(String userEmail) { this.userEmail = userEmail; }
        public String getContactName() { return contactName; }
        public void setContactName(String contactName) { this.contactName = contactName; }
        public String getDeliveryMethod() { return deliveryMethod; }
        public void setDeliveryMethod(String deliveryMethod) { this.deliveryMethod = deliveryMethod; }
        public Double getTotalBill() { return totalBill; }
        public void setTotalBill(Double totalBill) { this.totalBill = totalBill; }
        public LocalDateTime getCreatedAt() { return createdAt; }
        public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
    }
}