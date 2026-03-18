package com.smartparking.repository;

import com.smartparking.entity.FavoriteSlot;
import com.smartparking.entity.ParkingSlot;
import com.smartparking.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;

public interface FavoriteSlotRepository extends JpaRepository<FavoriteSlot, Long> {
    List<FavoriteSlot> findByUser(User user);
    Optional<FavoriteSlot> findByUserAndSlot(User user, ParkingSlot slot);
    void deleteByUserAndSlot(User user, ParkingSlot slot);
    boolean existsByUserAndSlot(User user, ParkingSlot slot);
}
