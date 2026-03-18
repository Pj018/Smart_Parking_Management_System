package com.smartparking.repository;

import com.smartparking.entity.Review;
import com.smartparking.entity.Booking;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.Optional;
import java.util.List;

public interface ReviewRepository extends JpaRepository<Review, Long> {
    Optional<Review> findByBooking(Booking booking);
    List<Review> findAllByOrderByCreatedAtDesc();

    List<Review> findTop6ByRatingGreaterThanEqualOrderByCreatedAtDesc(Integer rating);
    
    @Query("SELECT AVG(r.rating) FROM Review r")
    Double getAverageRating();
}
