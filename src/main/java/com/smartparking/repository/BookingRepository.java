package com.smartparking.repository;

import com.smartparking.entity.Booking;
import com.smartparking.entity.BookingStatus;
import com.smartparking.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import com.smartparking.entity.Vehicle;

public interface BookingRepository extends JpaRepository<Booking, Long> {
    List<Booking> findByUserOrderByStartTimeDesc(User user);

    Optional<Booking> findByBookingCode(String bookingCode);

    List<Booking> findByStatus(BookingStatus status);

    List<Booking> findByVehicleAndStatusIn(Vehicle vehicle, List<BookingStatus> statuses);

    @Query("SELECT b FROM Booking b WHERE b.slot.id = :slotId AND b.status IN :statuses AND " +
           "((b.startTime < :endTime AND b.endTime > :startTime))")
    List<Booking> findOverlappingBookings(@Param("slotId") Long slotId, 
                                         @Param("startTime") LocalDateTime startTime, 
                                         @Param("endTime") LocalDateTime endTime,
                                         @Param("statuses") List<BookingStatus> statuses);

    @Query("SELECT DATE(b.createdAt) as date, SUM(b.estimatedAmount) as revenue FROM Booking b WHERE b.status = 'COMPLETED' GROUP BY DATE(b.createdAt) ORDER BY DATE(b.createdAt)")
    List<Object[]> getRevenueByDate();

    @Query("SELECT HOUR(b.startTime) as hour, COUNT(b) as count FROM Booking b GROUP BY HOUR(b.startTime) ORDER BY hour")
    List<Object[]> getBookingsByHour();

    @Query("SELECT b.slot.zone.name as zone, COUNT(b) as count FROM Booking b GROUP BY b.slot.zone.name")
    List<Object[]> getBookingsByZone();
}
