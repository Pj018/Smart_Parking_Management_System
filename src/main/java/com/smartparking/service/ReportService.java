package com.smartparking.service;

import com.smartparking.entity.Booking;
import com.smartparking.repository.BookingRepository;
import com.smartparking.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ReportService {

    @Autowired
    private BookingRepository bookingRepository;

    @Autowired
    private UserRepository userRepository;

    public List<Object[]> getRevenueStats() {
        return bookingRepository.getRevenueByDate();
    }

    public List<Object[]> getPeakHourStats() {
        return bookingRepository.getBookingsByHour();
    }

    public List<Object[]> getZoneStats() {
        return bookingRepository.getBookingsByZone();
    }

    public List<Object[]> getUserGrowthStats() {
        return userRepository.getUserGrowthByDate();
    }

    public String exportBookingsToCSV() {
        List<Booking> bookings = bookingRepository.findAll();
        StringBuilder csv = new StringBuilder();
        csv.append("Booking ID,Customer,Slot,Vehicle,Start Time,End Time,Amount,Status\n");
        
        for (Booking b : bookings) {
            csv.append(String.format("%s,%s,%s,%s,%s,%s,%s,%s\n",
                b.getBookingCode(),
                b.getUser() != null ? b.getUser().getName() : "N/A",
                b.getSlot() != null ? b.getSlot().getSlotNumber() : "N/A",
                b.getVehicle() != null ? b.getVehicle().getPlateNumber() : "N/A",
                b.getStartTime(),
                b.getEndTime(),
                b.getEstimatedAmount(),
                b.getStatus()
            ));
        }
        return csv.toString();
    }
}
