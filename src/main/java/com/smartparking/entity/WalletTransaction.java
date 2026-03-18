package com.smartparking.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDateTime;

@Entity
@Table(name = "wallet_transactions")
@Data
public class WalletTransaction {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    private Double amount;
    
    @Enumerated(EnumType.STRING)
    private TransactionType type; // TOPUP, PAYMENT, REFUND

    private String description;
    private LocalDateTime timestamp;
    private String referenceId; // Booking code or payment ref

    public enum TransactionType {
        TOPUP, PAYMENT, REFUND
    }
}
