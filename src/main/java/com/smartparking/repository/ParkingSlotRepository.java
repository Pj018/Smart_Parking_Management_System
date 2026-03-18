package com.smartparking.repository;

import com.smartparking.entity.ParkingSlot;
import com.smartparking.entity.ParkingZone;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ParkingSlotRepository extends JpaRepository<ParkingSlot, Long> {
    List<ParkingSlot> findByZone(ParkingZone zone);
}
