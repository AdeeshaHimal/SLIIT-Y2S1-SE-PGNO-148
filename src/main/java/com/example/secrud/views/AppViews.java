package com.example.secrud.views;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AppViews {
    @GetMapping("/")
    public String index(){
        return "index";
    }
    @GetMapping("/create-booking")
    public String createBooking(){
        return "booking_management/create_booking";
    }

    @GetMapping("/create-payment")
    public String createPayment(){
        return "payment_management/create_payment";
    }

    @GetMapping("/my-bookings")
    public String myBookings(){
        return "booking_management/my_bookings";
    }

    @GetMapping("/my-payments")
    public String myPayments(){
        return "payment_management/my_payments";
    }



    @GetMapping("/admin-dashboard")
    public String adminDashboard(){
        return "admin_dashboard";
    }

    @GetMapping("/food-item-management")
    public String adminFoods(){
        return  "food_management/admin_list";
    }

    @GetMapping("/payment-management")
    public String adminPayments(){
        return  "payment_management/admin_list";
    }

    @GetMapping("/booking-management")
    public String adminBookings(){
        return  "booking_management/admin_list";
    }
    @GetMapping("/order-management")
    public String adminOrders(){
        return  "order_management/admin_list";
    }
    @GetMapping("/foods-beverages")
    public String userFoodItems(){
        return  "food_management/user_list";
    }
    @GetMapping("/food-orders")
    public String myOrders(){
        return  "order_management/my_orders";
    }
    @GetMapping("/my-orders")
    public String foodOrders(){
        return  "order_management/user_list";
    }
}
