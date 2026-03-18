package com.smartparking.scheduler;

import com.smartparking.entity.Booking;
import com.smartparking.entity.BookingStatus;
import com.smartparking.entity.ParkingSlot;
import com.smartparking.entity.SlotStatus;
import com.smartparking.repository.BookingRepository;
import com.smartparking.repository.ParkingSlotRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Component
public class AutoReleaseScheduler {

    @Autowired
    private BookingRepository bookingRepository;

    @Autowired
    private ParkingSlotRepository parkingSlotRepository;

    @Scheduled(fixedDelay = 30000) // Every 30 seconds
    @Transactional
    public void autoReleaseExpiredPendingBookings() {
        LocalDateTime now = LocalDateTime.now();
        List<Booking> pendingBookings = bookingRepository.findByStatus(BookingStatus.PENDING);

        for (Booking booking : pendingBookings) {
            // Cancel if:
            // 1. User is more than 15 minutes late for their Start Time (Updated from 30 mins to 15 mins)
            // 2. OR the entire booking duration has already passed
            boolean isLateForEntry = now.isAfter(booking.getStartTime().plusMinutes(15));
            boolean isDurationExpired = now.isAfter(booking.getEndTime());

            if (isLateForEntry || isDurationExpired) {
                booking.setStatus(BookingStatus.CANCELLED);

                ParkingSlot slot = booking.getSlot();
                if (slot != null && slot.getStatus() == SlotStatus.RESERVED) {
                    slot.setStatus(SlotStatus.AVAILABLE);
                    parkingSlotRepository.save(slot);
                }

                bookingRepository.save(booking);
                System.out.println("Auto-cancelled (No-Show/Expired): " + booking.getBookingCode());
            }
        }
    }

    @Scheduled(fixedDelay = 60000) // Every minute
    @Transactional
    public void lockSlotsForUpcomingBookings() {
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime threshold = now.plusMinutes(30);

        List<Booking> pendingBookings = bookingRepository.findByStatus(BookingStatus.PENDING);
        for (Booking booking : pendingBookings) {
            // If booking starts in less than 30 mins OR it has already started (but hasn't exceeded 15 min late limit)
            if (booking.getStartTime().isBefore(threshold) && !now.isAfter(booking.getStartTime().plusMinutes(15))) {
                ParkingSlot slot = booking.getSlot();
                if (slot != null && slot.getStatus() == SlotStatus.AVAILABLE) {
                    slot.setStatus(SlotStatus.RESERVED);
                    parkingSlotRepository.save(slot);
                    System.out.println("Locked slot " + slot.getSlotNumber() + " for upcoming booking " + booking.getBookingCode());
                }
            }
        }
    }
}
