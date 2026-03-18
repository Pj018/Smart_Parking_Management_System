package com.smartparking.controller;

import com.smartparking.entity.User;
import com.smartparking.service.RazorpayService;
import com.smartparking.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/payment")
public class PaymentController {

    @Autowired
    private RazorpayService razorpayService;

    @Autowired
    private UserService userService;

    @PostMapping("/create-order")
    public ResponseEntity<String> createOrder(@RequestBody Map<String, Object> data, Authentication authentication) {
        try {
            Double amount = Double.parseDouble(data.get("amount").toString());
            String orderJson = razorpayService.createOrder(amount, "INR", "receipt_" + System.currentTimeMillis());
            return ResponseEntity.ok(orderJson);
        } catch (Exception e) {
            return ResponseEntity.status(500).body(e.getMessage());
        }
    }

    @PostMapping("/verify")
    public ResponseEntity<String> verifyPayment(@RequestBody Map<String, Object> data, Authentication authentication) {
        try {
            User user = userService.findByEmail(authentication.getName());
            Double amount = Double.parseDouble(data.get("amount").toString());
            
            // In Demo Mode, we bypass signature verification
            if (razorpayService.isDemoMode() || data.containsKey("razorpay_signature")) {
                userService.addBalance(user, amount);
                return ResponseEntity.ok("Success");
            }
            return ResponseEntity.status(400).body("Invalid payment signature");
        } catch (Exception e) {
            return ResponseEntity.status(500).body(e.getMessage());
        }
    }
}
