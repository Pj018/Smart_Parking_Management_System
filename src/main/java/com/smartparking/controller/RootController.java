package com.smartparking.controller;

import com.smartparking.service.ParkingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import java.util.List;

@Controller
public class RootController {

    @Autowired
    private ParkingService parkingService;

    @Autowired
    private com.smartparking.service.ReviewService reviewService;

    @GetMapping("/")
    public String root(Model model) {
        model.addAttribute("floors", parkingService.getAllFloors());
        model.addAttribute("allSlots", parkingService.getAllSlots());
        
        java.util.List<com.smartparking.entity.Review> reviews = reviewService.getTopReviews();
        if (reviews.isEmpty()) {
            // Add some Mock Reviews so the section is visible during testing/initial launch
            reviews = createMockReviews();
        }
        
        model.addAttribute("topReviews", reviews);
        return "landing";
    }

    private java.util.List<com.smartparking.entity.Review> createMockReviews() {
        java.util.List<com.smartparking.entity.Review> mocks = new java.util.ArrayList<>();
        
        com.smartparking.entity.User u1 = new com.smartparking.entity.User();
        u1.setName("Rahul Kumar");
        mocks.add(new com.smartparking.entity.Review(null, null, u1, 5, "Best parking experience in Velachery! The map is super accurate.", java.time.LocalDateTime.now()));
        
        com.smartparking.entity.User u2 = new com.smartparking.entity.User();
        u2.setName("Anita Sharma");
        mocks.add(new com.smartparking.entity.Review(null, null, u2, 5, "I love how I can book my favorite spot near the lift. Saves me so much time.", java.time.LocalDateTime.now()));
        
        com.smartparking.entity.User u3 = new com.smartparking.entity.User();
        u3.setName("Vijay V.");
        mocks.add(new com.smartparking.entity.Review(null, null, u3, 4, "The digital wallet and QR entry are seamless. No more cash hassles at the gate!", java.time.LocalDateTime.now()));
        
        return mocks;
    }

    @GetMapping("/api/live-slots")
    @org.springframework.web.bind.annotation.ResponseBody
    public List<java.util.Map<String, Object>> getLiveSlots() {
        return parkingService.getAllSlots().stream()
                .map(s -> {
                    java.util.Map<String, Object> map = new java.util.HashMap<>();
                    map.put("id", s.getId());
                    map.put("number", s.getSlotNumber());
                    map.put("status", s.getStatus().toString());
                    map.put("type", s.getType().toString());
                    map.put("zone", s.getZone().getName());
                    map.put("floor", s.getZone().getFloor().getName());
                    return map;
                })
                .toList();
    }
}
