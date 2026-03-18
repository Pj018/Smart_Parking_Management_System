package com.smartparking.service;

import com.smartparking.entity.Review;
import com.smartparking.entity.Booking;
import com.smartparking.entity.User;
import com.smartparking.repository.ReviewRepository;
import com.smartparking.repository.BookingRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class ReviewService {

    @Autowired
    private ReviewRepository reviewRepository;

    @Autowired
    private BookingRepository bookingRepository;

    public Review saveReview(Long bookingId, User user, Integer rating, String comment) {
        Booking booking = bookingRepository.findById(bookingId).orElseThrow();
        
        // Validation: Booking must belong to user and be COMPLETED
        if (!booking.getUser().getId().equals(user.getId())) {
            throw new RuntimeException("Unauthorized: This booking belongs to another user.");
        }
        if (!booking.getStatus().toString().equals("COMPLETED")) {
            throw new RuntimeException("Wait: You can only rate completed parkings.");
        }
        
        // Check if already reviewed
        if (reviewRepository.findByBooking(booking).isPresent()) {
            throw new RuntimeException("You have already reviewed this booking.");
        }

        Review review = new Review();
        review.setBooking(booking);
        review.setUser(user);
        review.setRating(rating);
        review.setComment(comment);
        
        return reviewRepository.save(review);
    }

    public List<Review> getAllReviews() {
        return reviewRepository.findAllByOrderByCreatedAtDesc();
    }

    public Double getAverageRating() {
        Double avg = reviewRepository.getAverageRating();
        return avg != null ? avg : 0.0;
    }
    
    public void deleteReview(Long id) {
        reviewRepository.deleteById(id);
    }

    public List<Review> getTopReviews() {
        return reviewRepository.findTop6ByRatingGreaterThanEqualOrderByCreatedAtDesc(4);
    }
}
