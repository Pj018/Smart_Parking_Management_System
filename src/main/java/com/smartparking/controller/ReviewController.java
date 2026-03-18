package com.smartparking.controller;

import com.smartparking.entity.User;
import com.smartparking.service.ReviewService;
import com.smartparking.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import java.security.Principal;

@Controller
@RequestMapping("/reviews")
public class ReviewController {

    @Autowired
    private ReviewService reviewService;

    @Autowired
    private UserService userService;

    @PostMapping("/submit")
    public String submitReview(@RequestParam("bookingId") Long bookingId,
                             @RequestParam("rating") Integer rating,
                             @RequestParam("comment") String comment,
                             Principal principal) {
        User user = userService.findByEmail(principal.getName());
        try {
            reviewService.saveReview(bookingId, user, rating, comment);
            return "redirect:/user/mybookings?success=review_submitted";
        } catch (Exception e) {
            return "redirect:/user/mybookings?error=" + e.getMessage();
        }
    }
}
