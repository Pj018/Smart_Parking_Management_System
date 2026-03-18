package com.smartparking.service;

import com.razorpay.Order;
import com.razorpay.RazorpayClient;
import com.razorpay.RazorpayException;
import org.json.JSONObject;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import jakarta.annotation.PostConstruct;

@Service
public class RazorpayService {

    @Value("${razorpay.key.id}")
    private String keyId;

    @Value("${razorpay.key.secret}")
    private String keySecret;

    private RazorpayClient client;

    @PostConstruct
    public void init() {
        try {
            if (keyId != null && !keyId.contains("YourKeyHere")) {
                this.client = new RazorpayClient(keyId, keySecret);
            }
        } catch (Exception e) {
            System.err.println("Razorpay initialization failed. Running in Demo Mode.");
        }
    }

    public String createOrder(Double amount, String currency, String receipt) throws RazorpayException {
        if (client == null) {
            // Simulated Order for Demo
            JSONObject dummyOrder = new JSONObject();
            dummyOrder.put("id", "order_DEMO" + System.currentTimeMillis());
            dummyOrder.put("amount", (int) (amount * 100));
            dummyOrder.put("currency", currency);
            dummyOrder.put("status", "created");
            dummyOrder.put("is_demo", true);
            return dummyOrder.toString();
        }

        JSONObject orderRequest = new JSONObject();
        orderRequest.put("amount", (int) (amount * 100));
        orderRequest.put("currency", currency);
        orderRequest.put("receipt", receipt);

        Order order = client.orders.create(orderRequest);
        return order.toString();
    }
    
    public String getKeyId() {
        return keyId;
    }

    public boolean isDemoMode() {
        return client == null;
    }
}
