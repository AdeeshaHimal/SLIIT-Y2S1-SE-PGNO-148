package com.example.secrud.controller;

import com.example.secrud.dto.CartDTOs;
import com.example.secrud.services.CartService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/cart")
public class CartController {

    @Autowired
    private CartService cartService;

    @GetMapping("/{userEmail}")
    public ResponseEntity<?> getCart(@PathVariable String userEmail) {
        try {
            CartDTOs.CartResponse cart = cartService.getCartByUserEmail(userEmail);
            return ResponseEntity.ok(cart);
        } catch (Exception e) {
            return ResponseEntity.notFound().build();
        }
    }

    @PostMapping("/item")
    public ResponseEntity<?> addItem(@RequestBody CartDTOs.AddItemRequest request) {
        try {
            CartDTOs.CartResponse cart = cartService.addItemToCart(request);
            return ResponseEntity.ok(cart);
        } catch (Exception e) {
            return ResponseEntity.badRequest().build();
        }
    }

    @PutMapping("/item/{cartItemId}")
    public ResponseEntity<?> updateItem(@PathVariable Long cartItemId, @RequestBody CartDTOs.UpdateItemRequest request) {
        try {
            CartDTOs.CartResponse cart = cartService.updateCartItem(cartItemId, request);
            return ResponseEntity.ok(cart);
        } catch (Exception e) {
            return ResponseEntity.notFound().build();
        }
    }

    @DeleteMapping("/item/{cartItemId}")
    public ResponseEntity<?> removeItem(@PathVariable Long cartItemId) {
        try {
            cartService.removeItemFromCart(cartItemId);
            return ResponseEntity.ok().build();
        } catch (Exception e) {
            return ResponseEntity.notFound().build();
        }
    }
}