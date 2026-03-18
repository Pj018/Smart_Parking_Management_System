package com.smartparking.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Table(name = "favorite_slots")
@Data
public class FavoriteSlot {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne
    @JoinColumn(name = "user_id")
    private User user;

    @ManyToOne
    @JoinColumn(name = "slot_id")
    private ParkingSlot slot;
}
