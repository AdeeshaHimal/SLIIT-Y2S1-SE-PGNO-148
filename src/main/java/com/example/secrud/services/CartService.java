package com.example.secrud.services;

import com.example.secrud.dto.CartDTOs;
import com.example.secrud.models.CartModel;
import com.example.secrud.models.CartItemModel;
import com.example.secrud.models.FoodModel;
import com.example.secrud.repos.CartRepo;
import com.example.secrud.repos.FoodRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class CartService {

    @Autowired
    private CartRepo cartRepo;

    @Autowired
    private FoodRepo foodRepo;

    public CartDTOs.CartResponse getCartByUserEmail(String userEmail) {
        CartModel cart = cartRepo.findByUserEmail(userEmail).orElseThrow();
        return convertToCartResponse(cart);
    }

    public CartDTOs.CartResponse addItemToCart(CartDTOs.AddItemRequest request) {
        CartModel cart = cartRepo.findByUserEmail(request.getUserEmail())
                .orElseGet(() -> {
                    CartModel newCart = new CartModel(request.getUserEmail());
                    return cartRepo.save(newCart);
                });

        FoodModel food = foodRepo.findByIdAndDeleteStatusFalse(request.getFoodId()).orElseThrow();

        CartItemModel existingItem = cart.getItems().stream()
                .filter(item -> item.getFood().getId().equals(request.getFoodId()))
                .findFirst()
                .orElse(null);

        if (existingItem != null) {
            existingItem.setQuantity(existingItem.getQuantity() + request.getQuantity());
        } else {
            CartItemModel newItem = new CartItemModel(cart, food, request.getQuantity());
            cart.getItems().add(newItem);
        }

        CartModel savedCart = cartRepo.save(cart);
        return convertToCartResponse(savedCart);
    }

    public CartDTOs.CartResponse updateCartItem(Long cartItemId, CartDTOs.UpdateItemRequest request) {
        CartModel cart = cartRepo.findAll().stream()
                .filter(c -> c.getItems().stream().anyMatch(item -> item.getId().equals(cartItemId)))
                .findFirst()
                .orElseThrow();

        CartItemModel item = cart.getItems().stream()
                .filter(i -> i.getId().equals(cartItemId))
                .findFirst()
                .orElseThrow();

        item.setQuantity(request.getQuantity());
        CartModel savedCart = cartRepo.save(cart);
        return convertToCartResponse(savedCart);
    }

    public void removeItemFromCart(Long cartItemId) {
        CartModel cart = cartRepo.findAll().stream()
                .filter(c -> c.getItems().stream().anyMatch(item -> item.getId().equals(cartItemId)))
                .findFirst()
                .orElseThrow();

        cart.getItems().removeIf(item -> item.getId().equals(cartItemId));
        cartRepo.save(cart);
    }

    private CartDTOs.CartResponse convertToCartResponse(CartModel cart) {
        CartDTOs.CartResponse response = new CartDTOs.CartResponse();
        response.setId(cart.getId());
        response.setUserEmail(cart.getUserEmail());
        response.setCreatedAt(cart.getCreatedAt());
        response.setUpdatedAt(cart.getUpdatedAt());

        List<CartDTOs.CartItemResponse> itemResponses = cart.getItems().stream()
                .map(this::convertToCartItemResponse)
                .collect(Collectors.toList());
        response.setItems(itemResponses);

        return response;
    }

    private CartDTOs.CartItemResponse convertToCartItemResponse(CartItemModel item) {
        CartDTOs.CartItemResponse response = new CartDTOs.CartItemResponse();
        response.setId(item.getId());
        response.setFoodId(item.getFood().getId());
        response.setFoodName(item.getFood().getName());
        response.setFoodPrice(item.getFood().getPrice());
        response.setFoodImageUrl(item.getFood().getImageUrl());
        response.setQuantity(item.getQuantity());
        return response;
    }
}