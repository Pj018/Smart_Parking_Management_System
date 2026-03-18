package com.smartparking.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

@Entity
@Table(name = "parking_floors")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class ParkingFloor {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;
    private int floorNumber;

    @ManyToOne
    @JoinColumn(name = "mall_id")
    private Mall mall;

    @OneToMany(mappedBy = "floor", fetch = FetchType.EAGER)
    private List<ParkingZone> zones;
}
