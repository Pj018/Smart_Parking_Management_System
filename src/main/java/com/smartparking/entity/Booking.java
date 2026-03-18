package com.smartparking.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;

@Entity
@Table(name = "bookings")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Booking {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true)
    private String bookingCode;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    @ManyToOne
    @JoinColumn(name = "vehicle_id")
    private Vehicle vehicle;

    @ManyToOne
    @JoinColumn(name = "slot_id")
    private ParkingSlot slot;

    private LocalDateTime startTime;
    private LocalDateTime endTime;
    private LocalDateTime actualEntry;
    private LocalDateTime actualExit;

    private Double estimatedAmount;

    @Enumerated(EnumType.STRING)
    private BookingStatus status;

    @Enumerated(EnumType.STRING)
    @Column(name = "payment_method", length = 50)
    private PaymentMethod paymentMethod;

    private boolean checkinReminder10Sent = false;
    private boolean checkinReminder5Sent = false;
    private boolean expiryReminder15Sent = false; // kept for DB compatibility
    private boolean expiryReminder10Sent = false;
    private boolean expiryReminder5Sent = false;

    private LocalDateTime createdAt = LocalDateTime.now();
}
