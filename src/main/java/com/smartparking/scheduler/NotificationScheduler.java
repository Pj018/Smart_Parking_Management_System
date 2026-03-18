package com.smartparking.scheduler;

import com.smartparking.entity.Booking;
import com.smartparking.entity.BookingStatus;
import com.smartparking.repository.BookingRepository;
import com.smartparking.service.NotificationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.List;

@Component
public class NotificationScheduler {

    @Autowired
    private BookingRepository bookingRepository;

    @Autowired
    private NotificationService notificationService;

    // Runs every 1 minute
    @Scheduled(fixedRate = 60000)
    public void runMaintenanceTasks() {
        checkCheckinReminders();
        checkUpcomingExpirations();
    }

    private void checkCheckinReminders() {
        LocalDateTime now = LocalDateTime.now();
        List<Booking> pendingBookings = bookingRepository.findByStatus(BookingStatus.PENDING);
        
        for (Booking b : pendingBookings) {
            if (b.getStartTime() == null) continue;
            
            long minutesUntilStart = ChronoUnit.MINUTES.between(now, b.getStartTime());
            
            // 10 Minute Reminder
            if (minutesUntilStart <= 10 && minutesUntilStart > 5 && !b.isCheckinReminder10Sent()) {
                notificationService.sendNotification(
                    b.getUser(),
                    "🔔 Check-in Reminder",
                    "Hi " + b.getUser().getName() + ", your check-in time for slot " + 
                    b.getSlot().getSlotNumber() + " is in 10 minutes. Head to the mall gate!",
                    "CHECKIN"
                );
                b.setCheckinReminder10Sent(true);
                bookingRepository.save(b);
            }
            
            // 5 Minute Reminder
            if (minutesUntilStart <= 5 && minutesUntilStart >= 0 && !b.isCheckinReminder5Sent()) {
                notificationService.sendNotification(
                    b.getUser(),
                    "🚀 5 Minutes Left!",
                    "Your booking " + b.getBookingCode() + " starts in 5 minutes. Have your QR code ready at the gate!",
                    "CHECKIN"
                );
                b.setCheckinReminder5Sent(true);
                bookingRepository.save(b);
            }
        }
    }

    private void checkUpcomingExpirations() {
        LocalDateTime now = LocalDateTime.now();
        List<Booking> activeBookings = bookingRepository.findByStatus(BookingStatus.ACTIVE);
        
        for (Booking b : activeBookings) {
            if (b.getEndTime() == null) continue;
            
            long minutesLeft = ChronoUnit.MINUTES.between(now, b.getEndTime());
            String slotNumber = b.getSlot() != null ? b.getSlot().getSlotNumber() : "your slot";
            String userName = b.getUser().getName();

            // ⚠️ 10-Minute Expiry Warning
            if (minutesLeft <= 10 && minutesLeft > 5 && !b.isExpiryReminder10Sent()) {
                notificationService.sendNotification(
                    b.getUser(),
                    "⚠️ Parking Expiring in 10 Minutes!",
                    "Hi " + userName + ",\n\n" +
                    "Your parking in slot " + slotNumber + " (Booking: " + b.getBookingCode() + ") is expiring in 10 minutes.\n\n" +
                    "Please head to your vehicle and proceed to the exit, or extend your booking from the app to avoid overstay charges.",
                    "EXPIRY"
                );
                b.setExpiryReminder10Sent(true);
                bookingRepository.save(b);
            }

            // 🚨 5-Minute Urgent Warning
            if (minutesLeft <= 5 && minutesLeft >= 0 && !b.isExpiryReminder5Sent()) {
                notificationService.sendNotification(
                    b.getUser(),
                    "🚨 URGENT: Parking Expires in 5 Minutes!",
                    "Hi " + userName + ",\n\n" +
                    "URGENT! Your parking in slot " + slotNumber + " (Booking: " + b.getBookingCode() + ") expires in just 5 minutes!\n\n" +
                    "You must exit NOW or extend your booking immediately to avoid overstay penalty charges.",
                    "EXPIRY"
                );
                b.setExpiryReminder5Sent(true);
                bookingRepository.save(b);
            }
        }
    }
}
