package com.smartparking.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class BookingDTO {
    private Long id;
    private String bookingCode;
    private String userName;
    private String plateNumber;
    private String vehicleType;
    private String slotNumber;
    private String zoneName;
    private String floorName;
    private Long floorId;
    private String startTime;
    private String endTime;
    private String actualEntry;
    private String actualExit;
    private Double amount;
    private String status;
    private String paymentMethod;
    private boolean reviewed;
}
