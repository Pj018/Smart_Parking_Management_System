package com.smartparking.service;

import com.smartparking.entity.*;
import com.smartparking.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class ParkingService {

    @Autowired
    private MallRepository mallRepository;

    @Autowired
    private ParkingFloorRepository floorRepository;

    @Autowired
    private ParkingZoneRepository zoneRepository;

    @Autowired
    private ParkingSlotRepository slotRepository;

    @Autowired
    private BookingRepository bookingRepository;

    @Autowired
    private FavoriteSlotRepository favoriteSlotRepository;

    @Autowired
    private UserRepository userRepository;

    public Mall getMall() {
        List<Mall> malls = mallRepository.findAll();
        if (!malls.isEmpty()) {
            return malls.get(0);
        }
        return null;
    }

    public List<ParkingFloor> getAllFloors() {
        return floorRepository.findAll();
    }

    public List<ParkingZone> getZonesByFloor(Long floorId) {
        ParkingFloor floor = floorRepository.findById(floorId).orElseThrow();
        return zoneRepository.findByFloor(floor);
    }

    public List<ParkingSlot> getSlotsByZone(Long zoneId) {
        ParkingZone zone = zoneRepository.findById(zoneId).orElseThrow();
        return slotRepository.findByZone(zone);
    }

    public List<ParkingSlot> getAllSlots() {
        return slotRepository.findAll();
    }

    public Optional<ParkingSlot> getSlotById(Long id) {
        return slotRepository.findById(id);
    }

    public List<ParkingZone> getAllZones() {
        return zoneRepository.findAll();
    }

    public ParkingSlot saveSlot(ParkingSlot slot) {
        return slotRepository.save(slot);
    }

    public boolean deleteSlot(Long slotId) {
        ParkingSlot slot = slotRepository.findById(slotId).orElseThrow();

        // Check if slot is available
        if (slot.getStatus() != SlotStatus.AVAILABLE) {
            return false;
        }

        // Check if there are any active or pending bookings for this slot
        List<Booking> activeBookings = bookingRepository.findAll().stream()
                .filter(b -> b.getSlot() != null && b.getSlot().getId().equals(slotId))
                .filter(b -> b.getStatus() == BookingStatus.ACTIVE || b.getStatus() == BookingStatus.PENDING)
                .toList();

        if (!activeBookings.isEmpty()) {
            return false;
        }

        slotRepository.delete(slot);
        return true;
    }

    @org.springframework.transaction.annotation.Transactional
    public boolean toggleFavorite(User user, Long slotId) {
        ParkingSlot slot = slotRepository.findById(slotId).orElseThrow();
        Optional<FavoriteSlot> fav = favoriteSlotRepository.findByUserAndSlot(user, slot);
        if (fav.isPresent()) {
            favoriteSlotRepository.delete(fav.get());
            return false; // Removed
        } else {
            FavoriteSlot newFav = new FavoriteSlot();
            newFav.setUser(user);
            newFav.setSlot(slot);
            favoriteSlotRepository.save(newFav);
            return true; // Added
        }
    }

    public List<FavoriteSlot> getUserFavorites(User user) {
        return favoriteSlotRepository.findByUser(user);
    }

    public boolean isFavorite(User user, ParkingSlot slot) {
        return favoriteSlotRepository.existsByUserAndSlot(user, slot);
    }
}
