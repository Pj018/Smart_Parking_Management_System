package com.smartparking.service;

import com.smartparking.entity.*;
import com.smartparking.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

@Service
public class BookingService {

    @Autowired
    private BookingRepository bookingRepository;

    @Autowired
    private ParkingSlotRepository slotRepository;

    @Autowired
    private PaymentRepository paymentRepository;

    @Autowired
    private VehicleRepository vehicleRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private ReviewRepository reviewRepository;

    @Autowired
    private NotificationService notificationService;

    @Autowired
    private UserService userService;

    private static final double CAR_RATE_PER_HOUR = 50.0;
    private static final double BIKE_RATE_PER_HOUR = 20.0;

    public List<Booking> findAllBookings() {
        return bookingRepository.findAll();
    }

    public List<Booking> findUserBookings(User user) {
        return bookingRepository.findByUserOrderByStartTimeDesc(user);
    }

    public List<Booking> findPendingAndActiveBookings() {
        // Return both pending and active for a full operational view
        List<BookingStatus> statuses = List.of(BookingStatus.PENDING, BookingStatus.ACTIVE);
        // We could filter by date here, but for now getting all active/pending is good
        return bookingRepository.findAll().stream()
            .filter(b -> statuses.contains(b.getStatus()))
            .sorted((b1, b2) -> b2.getCreatedAt().compareTo(b1.getCreatedAt()))
            .toList();
    }

    public List<Booking> findRecentCompletedBookings() {
        return bookingRepository.findAll().stream()
            .filter(b -> b.getStatus() == BookingStatus.COMPLETED)
            .sorted((b1, b2) -> b2.getActualExit().compareTo(b1.getActualExit()))
            .limit(10)
            .toList();
    }

    public Booking findById(Long id) {
        return bookingRepository.findById(id).orElse(null);
    }

    public Booking findByCode(String code) {
        return bookingRepository.findByBookingCode(code).orElse(null);
    }

    @Transactional
    public Booking bookSlot(User user, Long vehicleId, Long slotId, LocalDateTime startTime, int durationMinutes) {
        Vehicle vehicle = vehicleRepository.findById(vehicleId).orElseThrow();
        ParkingSlot slot = slotRepository.findById(slotId).orElseThrow();

        LocalDateTime endTime = startTime.plusMinutes(durationMinutes);

        // Check for overlaps
        List<BookingStatus> activeStatuses = List.of(BookingStatus.PENDING, BookingStatus.ACTIVE);
        List<Booking> overlapping = bookingRepository.findOverlappingBookings(slotId, startTime, endTime,
                activeStatuses);

        if (!overlapping.isEmpty()) {
            throw new RuntimeException("Slot is already booked for this time period");
        }

        // Check if vehicle already has an active or pending booking
        List<Booking> vehicleActiveBookings = bookingRepository.findByVehicleAndStatusIn(vehicle, activeStatuses);
        if (!vehicleActiveBookings.isEmpty()) {
            Booking existing = vehicleActiveBookings.get(0);
            throw new RuntimeException("Vehicle " + vehicle.getPlateNumber() + " already has an " + existing.getStatus() + 
                " booking in Slot " + (existing.getSlot() != null ? existing.getSlot().getSlotNumber() : "N/A"));
        }

        double rate = vehicle.getType() == VehicleType.CAR ? CAR_RATE_PER_HOUR : BIKE_RATE_PER_HOUR;
        // Calculate amount based on minutes: (minutes / 60.0) * rate
        double estimatedAmount = (durationMinutes / 60.0) * rate;
        // Round to 2 decimal places
        estimatedAmount = Math.round(estimatedAmount * 100.0) / 100.0;

        // 24-Hour Rule: Pre-pay only if more than 24 hours away
        long hoursUntilStart = java.time.Duration.between(LocalDateTime.now(), startTime).toHours();
        boolean isPrePaymentRequired = hoursUntilStart >= 24;

        Booking booking = new Booking();
        booking.setBookingCode("PKG-" + startTime.format(DateTimeFormatter.ofPattern("yyyyMMdd")) + "-"
                + UUID.randomUUID().toString().substring(0, 4).toUpperCase());
        booking.setUser(user);
        booking.setVehicle(vehicle);
        booking.setSlot(slot);
        booking.setStartTime(startTime);
        booking.setEndTime(endTime);
        booking.setStatus(BookingStatus.PENDING);

        if (isPrePaymentRequired) {
            // Advance Payment Logic
            userService.deductBalance(user, estimatedAmount, "Booking Payment: " + booking.getBookingCode(), booking.getBookingCode());

            booking.setEstimatedAmount(estimatedAmount);
            booking.setPaymentMethod(PaymentMethod.WALLET);

            // Create Payment record
            Payment payment = new Payment();
            payment.setBooking(booking);
            payment.setAmount(estimatedAmount);
            payment.setMethod(PaymentMethod.WALLET);
            payment.setPaymentStatus(PaymentStatus.COMPLETED);
            payment.setPaidAt(LocalDateTime.now());
            payment.setTransactionRef("PRE-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
            paymentRepository.save(payment);
        } else {
            // Post-payment Logic (Pay at Exit)
            booking.setEstimatedAmount(0.0); // Nothing paid yet
            // The user will pay the full actual cost during checkout
        }

        // If booking is within 30 minutes, set slot to RESERVED immediately
        if (startTime.isBefore(LocalDateTime.now().plusMinutes(30))) {
            slot.setStatus(SlotStatus.RESERVED);
            slotRepository.save(slot);
        }

        Booking savedBooking = bookingRepository.save(booking);

        // Send Booking Confirmation Email
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a");
        notificationService.sendNotification(
            user,
            "🎟️ Parking Booking Confirmed: " + savedBooking.getBookingCode(),
            "Hi " + user.getName() + ",\n\nYour parking slot has been successfully booked!\n\nBooking Summary:\n" +
            "Booking ID: " + savedBooking.getBookingCode() + "\n" +
            "Slot: " + slot.getSlotNumber() + " (Zone " + slot.getZone().getName() + ")\n" +
            "Vehicle: " + vehicle.getPlateNumber() + " (" + vehicle.getBrand() + ")\n" +
            "Check-in Time: " + startTime.format(formatter) + "\n\n" +
            "Please show this Booking ID at the mall entrance. See you soon!",
            "BOOKING"
        );

        return savedBooking;
    }

    @Transactional
    public boolean cancelBooking(Long bookingId, User user) {
        Booking booking = bookingRepository.findById(bookingId).orElseThrow();

        if (booking.getUser().getId().equals(user.getId()) && booking.getStatus() == BookingStatus.PENDING) {
            LocalDateTime now = LocalDateTime.now();
            double refundPercentage = 0.0;

            if (now.isBefore(booking.getStartTime().minusHours(24))) {
                refundPercentage = 1.0; // 100% refund
            } else if (now.isBefore(booking.getStartTime().minusHours(2))) {
                refundPercentage = 0.5; // 50% refund
            }

            if (refundPercentage > 0) {
                double refundAmount = booking.getEstimatedAmount() * refundPercentage;
                userService.addBalance(user, refundAmount); // This will log it as TOPUP, maybe add a refundType to addBalance or a separate refund method
            }

            booking.setStatus(BookingStatus.CANCELLED);
            ParkingSlot slot = booking.getSlot();
            // Only release slot if it was RESERVED for this booking
            if (slot.getStatus() == SlotStatus.RESERVED) {
                slot.setStatus(SlotStatus.AVAILABLE);
                slotRepository.save(slot);
            }

            bookingRepository.save(booking);
            return true;
        }
        return false;
    }

    @Transactional
    public boolean extendBooking(Long bookingId, User user, int additionalMinutes) {
        Booking booking = bookingRepository.findById(bookingId).orElseThrow();

        // Only allow extending Active or Pending bookings
        if (booking.getUser().getId().equals(user.getId()) &&
                (booking.getStatus() == BookingStatus.ACTIVE || booking.getStatus() == BookingStatus.PENDING)) {

            // 1. Update End Time
            booking.setEndTime(booking.getEndTime().plusMinutes(additionalMinutes));

            // 2. Calculate Additional Cost
            double rate = booking.getVehicle().getType() == VehicleType.CAR ? CAR_RATE_PER_HOUR : BIKE_RATE_PER_HOUR;
            double extraCost = (additionalMinutes / 60.0) * rate;

            // 3. Update Estimated Amount
            booking.setEstimatedAmount(booking.getEstimatedAmount() + extraCost);

            bookingRepository.save(booking);
            return true;
        }
        return false;
    }

    @Transactional
    public boolean checkIn(String bookingCode) {
        Booking booking = bookingRepository.findByBookingCode(bookingCode).orElse(null);
        if (booking != null && booking.getStatus() == BookingStatus.PENDING) {
            LocalDateTime now = LocalDateTime.now();

            // Allow check-in max 1 hour early
            if (now.isBefore(booking.getStartTime().minusMinutes(60))) {
                throw new RuntimeException("Too early to check-in. Booking starts at: "
                        + booking.getStartTime().format(DateTimeFormatter.ofPattern("HH:mm")));
            }

            booking.setActualEntry(now);
            booking.setStatus(BookingStatus.ACTIVE);

            ParkingSlot slot = booking.getSlot();
            slot.setStatus(SlotStatus.OCCUPIED);

            slotRepository.save(slot);
            bookingRepository.save(booking);

            // Send Check-in Receipt
            notificationService.sendNotification(
                booking.getUser(),
                "✅ Welcome to Nexus Mall",
                "You have successfully checked into slot " + slot.getSlotNumber() + 
                ". Enjoy your visit!",
                "CHECKIN"
            );
            return true;
        }
        return false;
    }

    @Transactional
    public Payment checkOut(String bookingCode, PaymentMethod method) {
        Booking booking = bookingRepository.findByBookingCode(bookingCode).orElse(null);
        if (booking != null && booking.getStatus() == BookingStatus.ACTIVE) {
            LocalDateTime now = LocalDateTime.now();
            booking.setActualExit(now);
            booking.setStatus(BookingStatus.COMPLETED);

            ParkingSlot slot = booking.getSlot();
            if (slot != null) {
                slot.setStatus(SlotStatus.AVAILABLE);
                slotRepository.save(slot);
            }

            long minutes = Duration.between(booking.getActualEntry(), now).toMinutes();
            long hours = (long) Math.ceil(minutes / 60.0);
            hours = Math.max(1, hours);

            double rate = booking.getVehicle().getType() == VehicleType.CAR ? CAR_RATE_PER_HOUR : BIKE_RATE_PER_HOUR;
            double actualTotalAmount = hours * rate;

            double prepaidAmount = booking.getEstimatedAmount();
            double remainingToPay = actualTotalAmount - prepaidAmount;

            if (remainingToPay > 0) {
                // If staying longer, deduct from wallet if possible or just log it
                if (method == PaymentMethod.WALLET) {
                    userService.deductBalance(booking.getUser(), remainingToPay, "Overstay Payment: " + booking.getBookingCode(), booking.getBookingCode());
                }
                // Create additional payment record
                Payment extraPayment = new Payment();
                extraPayment.setBooking(booking);
                extraPayment.setAmount(remainingToPay);
                extraPayment.setMethod(method);
                extraPayment.setPaymentStatus(PaymentStatus.COMPLETED);
                extraPayment.setPaidAt(now);
                extraPayment.setTransactionRef("EXT-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
                paymentRepository.save(extraPayment);
            }

            booking.setEstimatedAmount(actualTotalAmount); // Now represents total paid
            booking.setPaymentMethod(method);
            bookingRepository.save(booking);

            // Send Detailed Check-out Receipt Notification
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a");
            notificationService.sendNotification(
                booking.getUser(),
                "🏁 Parking Receipt: " + booking.getBookingCode(),
                "Hi " + booking.getUser().getName() + ",\n\n" +
                "Thank you for visiting Nexus Mall! Your parking session is complete.\n\n" +
                "🧾 FINAL INVOICE\n" +
                "Booking ID: " + booking.getBookingCode() + "\n" +
                "Vehicle: " + booking.getVehicle().getPlateNumber() + "\n" +
                "Entry Time: " + booking.getActualEntry().format(formatter) + "\n" +
                "Exit Time: " + now.format(formatter) + "\n" +
                "Total Duration: " + hours + (hours == 1 ? " hour" : " hours") + "\n\n" +
                "Total Amount Paid: Rs " + actualTotalAmount + "\n" +
                "Payment Method: " + method.toString() + "\n\n" +
                "We hope to see you again soon!",
                "CHECKOUT"
            );

            // We return a payment object, let's create a summary one or return the last one
            Payment summaryPayment = new Payment();
            summaryPayment.setBooking(booking);
            summaryPayment.setAmount(actualTotalAmount);
            summaryPayment.setMethod(method);
            summaryPayment.setPaymentStatus(PaymentStatus.COMPLETED);
            summaryPayment.setPaidAt(now);
            return summaryPayment;
        }
        return null; // or throw exception
    }

    public List<BookingDTO> convertToDTO(List<Booking> bookings) {
        List<BookingDTO> dtos = new ArrayList<>();
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm");
        for (Booking b : bookings) {
            BookingDTO dto = new BookingDTO();
            dto.setId(b.getId());
            dto.setBookingCode(b.getBookingCode());
            dto.setUserName(b.getUser().getName());
            dto.setPlateNumber(b.getVehicle().getPlateNumber());
            dto.setVehicleType(b.getVehicle().getType().toString());
            if (b.getSlot() != null) {
                dto.setSlotNumber(b.getSlot().getSlotNumber());
                if (b.getSlot().getZone() != null) {
                    dto.setZoneName(b.getSlot().getZone().getName());
                    if (b.getSlot().getZone().getFloor() != null) {
                        dto.setFloorName(b.getSlot().getZone().getFloor().getName());
                        dto.setFloorId(b.getSlot().getZone().getFloor().getId());
                    }
                }
            } else {
                dto.setSlotNumber("—");
            }
            dto.setStartTime(b.getStartTime() != null ? b.getStartTime().format(formatter) : "—");
            dto.setEndTime(b.getEndTime() != null ? b.getEndTime().format(formatter) : "—");
            dto.setActualEntry(b.getActualEntry() != null ? b.getActualEntry().format(formatter) : "—");
            dto.setActualExit(b.getActualExit() != null ? b.getActualExit().format(formatter) : "—");
            dto.setAmount(b.getEstimatedAmount());
            dto.setStatus(b.getStatus().toString());
            dto.setPaymentMethod(b.getPaymentMethod() != null ? b.getPaymentMethod().toString() : "—");
            dto.setReviewed(reviewRepository.findByBooking(b).isPresent());
            dtos.add(dto);
        }
        return dtos;
    }
}
