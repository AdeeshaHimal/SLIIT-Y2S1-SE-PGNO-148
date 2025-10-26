package y2s1.pgno148.movie_reservation_system.food.services;

import y2s1.pgno148.movie_reservation_system.food.dto.OrderDTOs;
import y2s1.pgno148.movie_reservation_system.food.models.OrderModel;
import y2s1.pgno148.movie_reservation_system.food.models.OrderItemModel;
import y2s1.pgno148.movie_reservation_system.food.models.FoodModel;
import y2s1.pgno148.movie_reservation_system.food.models.OrderStatus; // 👈 ADD THIS IMPORT
import y2s1.pgno148.movie_reservation_system.food.repos.OrderRepo;
import y2s1.pgno148.movie_reservation_system.food.repos.FoodRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class OrderService {

    @Autowired
    private OrderRepo orderRepo;

    @Autowired
    private FoodRepo foodRepo;

    public OrderDTOs.OrderResponse createOrder(OrderDTOs.CreateOrderRequest request) {
        Double totalBill = calculateTotalBill(request.getItems());

        OrderModel order = new OrderModel(
                request.getUserEmail(),
                request.getAddress(),
                request.getContactName(),
                request.getContactNumber(),
                request.getDeliveryMethod(),
                totalBill
        );

        // 👇 SET DEFAULT STATUS (PENDING)
        order.setOrderStatus(OrderStatus.PENDING);

        for (OrderDTOs.OrderItemRequest itemRequest : request.getItems()) {
            FoodModel food = foodRepo.findByIdAndDeleteStatusFalse(itemRequest.getFoodId()).orElseThrow();
            OrderItemModel orderItem = new OrderItemModel(order, food, itemRequest.getQuantity(), food.getPrice());
            order.getItems().add(orderItem);
        }

        OrderModel savedOrder = orderRepo.save(order);
        return convertToOrderResponse(savedOrder);
    }

    // 👇 NEW METHOD: Update order status
    public OrderDTOs.OrderResponse updateOrderStatus(Long id, OrderStatus newStatus) {
        OrderModel order = orderRepo.findByIdAndDeleteStatusFalse(id).orElseThrow();
        order.setOrderStatus(newStatus);
        OrderModel updatedOrder = orderRepo.save(order);
        return convertToOrderResponse(updatedOrder);
    }

    public List<OrderDTOs.OrderListItem> getAllOrders() {
        List<OrderModel> orders = orderRepo.findAllActiveOrders();
        return orders.stream().map(this::convertToOrderListItem).collect(Collectors.toList());
    }

    public OrderDTOs.OrderResponse getOrderById(Long id) {
        OrderModel order = orderRepo.findByIdAndDeleteStatusFalse(id).orElseThrow();
        return convertToOrderResponse(order);
    }

    public List<OrderDTOs.OrderListItem> getOrdersByUserEmail(String userEmail) {
        List<OrderModel> orders = orderRepo.findByUserEmailAndDeleteStatusFalse(userEmail);
        return orders.stream().map(this::convertToOrderListItem).collect(Collectors.toList());
    }

    public void deleteOrder(Long id) {
        OrderModel order = orderRepo.findByIdAndDeleteStatusFalse(id).orElseThrow();
        order.setDeleteStatus(true);
        orderRepo.save(order);
    }

    public OrderDTOs.OrderResponse updateOrder(Long id, OrderDTOs.CreateOrderRequest request) {
        OrderModel order = orderRepo.findByIdAndDeleteStatusFalse(id).orElseThrow();
        
        order.setDeliveryMethod(request.getDeliveryMethod());
        order.setOrderStatus(request.getOrderStatus());

        OrderModel updatedOrder = orderRepo.save(order);
        return convertToOrderResponse(updatedOrder);
    }

    private Double calculateTotalBill(List<OrderDTOs.OrderItemRequest> items) {
        return items.stream()
                .mapToDouble(item -> {
                    FoodModel food = foodRepo.findByIdAndDeleteStatusFalse(item.getFoodId()).orElseThrow();
                    return food.getPrice() * item.getQuantity();
                })
                .sum();
    }

    private OrderDTOs.OrderResponse convertToOrderResponse(OrderModel order) {
        OrderDTOs.OrderResponse response = new OrderDTOs.OrderResponse();
        response.setId(order.getId());
        response.setUserEmail(order.getUserEmail());
        response.setAddress(order.getAddress());
        response.setContactName(order.getContactName());
        response.setContactNumber(order.getContactNumber());
        response.setDeliveryMethod(order.getDeliveryMethod());
        response.setTotalBill(order.getTotalBill());
        response.setCreatedAt(order.getCreatedAt());
        response.setUpdatedAt(order.getUpdatedAt());

        // 👇 INCLUDE ORDER STATUS
        response.setOrderStatus(order.getOrderStatus());

        List<OrderDTOs.OrderItemResponse> itemResponses = order.getItems().stream()
                .map(this::convertToOrderItemResponse)
                .collect(Collectors.toList());
        response.setItems(itemResponses);

        return response;
    }

    private OrderDTOs.OrderListItem convertToOrderListItem(OrderModel order) {
        OrderDTOs.OrderListItem item = new OrderDTOs.OrderListItem();
        item.setId(order.getId());
        item.setUserEmail(order.getUserEmail());
        item.setContactName(order.getContactName());
        item.setDeliveryMethod(order.getDeliveryMethod());
        item.setTotalBill(order.getTotalBill());
        item.setCreatedAt(order.getCreatedAt());


        item.setOrderStatus(order.getOrderStatus());

        return item;
    }

    private OrderDTOs.OrderItemResponse convertToOrderItemResponse(OrderItemModel orderItem) {
        OrderDTOs.OrderItemResponse response = new OrderDTOs.OrderItemResponse();
        response.setId(orderItem.getId());
        response.setFoodId(orderItem.getFood().getId());
        response.setFoodName(orderItem.getFood().getName());
        response.setFoodImageUrl(orderItem.getFood().getImageUrl());
        response.setQuantity(orderItem.getQuantity());
        response.setUnitPrice(orderItem.getUnitPrice());
        return response;
    }
}