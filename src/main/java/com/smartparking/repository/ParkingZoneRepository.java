package com.smartparking.repository;

import com.smartparking.entity.ParkingFloor;
import com.smartparking.entity.ParkingZone;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ParkingZoneRepository extends JpaRepository<ParkingZone, Long> {
    List<ParkingZone> findByFloor(ParkingFloor floor);
}
