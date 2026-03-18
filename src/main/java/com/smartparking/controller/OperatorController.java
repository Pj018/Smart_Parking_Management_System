package com.smartparking.controller;

import com.smartparking.entity.PaymentMethod;
import com.smartparking.service.BookingService;
import com.smartparking.service.ParkingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/operator")
public class OperatorController {

    @Autowired
    private com.smartparking.service.UserService userService;

    @Autowired
    private com.smartparking.service.BookingService bookingService;

    @Autowired
    private com.smartparking.service.ParkingService parkingService;

    @GetMapping("/dashboard")
    public String dashboard(org.springframework.security.core.Authentication authentication, Model model) {
        com.smartparking.entity.User user = userService.findByEmail(authentication.getName());
        model.addAttribute("user", user);
        model.addAttribute("recentBookings", bookingService.convertToDTO(bookingService.findPendingAndActiveBookings()));
        model.addAttribute("completedBookings", bookingService.convertToDTO(bookingService.findRecentCompletedBookings()));
        return "operator/dashboard";
    }

    @GetMapping("/api/arrivals")
    @ResponseBody
    public java.util.List<com.smartparking.entity.BookingDTO> getArrivals() {
        return bookingService.convertToDTO(bookingService.findPendingAndActiveBookings());
    }

    @GetMapping("/api/history")
    @ResponseBody
    public java.util.List<com.smartparking.entity.BookingDTO> getHistory() {
        return bookingService.convertToDTO(bookingService.findRecentCompletedBookings());
    }

    @GetMapping("/profile")
    public String profile(org.springframework.security.core.Authentication authentication, Model model) {
        com.smartparking.entity.User user = userService.findByEmail(authentication.getName());
        model.addAttribute("user", user);
        return "operator/profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@ModelAttribute com.smartparking.entity.User updatedUser, 
                               org.springframework.security.core.Authentication authentication) {
        com.smartparking.entity.User user = userService.findByEmail(authentication.getName());
        updatedUser.setId(user.getId());
        userService.updateUserProfile(updatedUser);
        return "redirect:/operator/profile?success=profile";
    }

    @PostMapping("/profile/password")
    public String changePassword(@RequestParam("oldPassword") String oldPassword,
                                @RequestParam("newPassword") String newPassword,
                                org.springframework.security.core.Authentication authentication) {
        com.smartparking.entity.User user = userService.findByEmail(authentication.getName());
        if (userService.updatePassword(user, oldPassword, newPassword)) {
            return "redirect:/operator/profile?success=password";
        }
        return "redirect:/operator/profile?error=password";
    }

    @PostMapping("/uploadProfilePhoto")
    public String uploadProfilePhoto(@RequestParam("photo") org.springframework.web.multipart.MultipartFile file,
                                    org.springframework.security.core.Authentication authentication) {
        if (!file.isEmpty()) {
            try {
                com.smartparking.entity.User user = userService.findByEmail(authentication.getName());
                String fileName = user.getId() + "_op_" + System.currentTimeMillis() + "_" + file.getOriginalFilename();
                String uploadPath = "src/main/resources/static/uploads/profile/";

                java.io.File dir = new java.io.File(uploadPath);
                if (!dir.exists()) dir.mkdirs();

                java.nio.file.Path path = java.nio.file.Paths.get(uploadPath + fileName);
                java.nio.file.Files.copy(file.getInputStream(), path, java.nio.file.StandardCopyOption.REPLACE_EXISTING);

                userService.updateProfileImage(user, fileName);
                return "redirect:/operator/profile?success=photo_updated";
            } catch (Exception e) {
                return "redirect:/operator/profile?error=upload_failed";
            }
        }
        return "redirect:/operator/profile?error=empty_file";
    }

    @GetMapping("/checkin")
    public String checkInPage() {
        return "operator/checkin";
    }

    @PostMapping("/checkin")
    public String processCheckIn(@RequestParam("bookingCode") String bookingCode, Model model) {
        try {
            com.smartparking.entity.Booking booking = bookingService.findByCode(bookingCode);
            if (booking == null) {
                model.addAttribute("error", "Booking code not found.");
                return "operator/checkin";
            }
            if (booking.getStatus() == com.smartparking.entity.BookingStatus.ACTIVE) {
                model.addAttribute("booking", booking);
                model.addAttribute("alreadyCheckedIn", true);
                return "operator/checkin";
            }
            boolean success = bookingService.checkIn(bookingCode);
            if (success) {
                model.addAttribute("booking", bookingService.findByCode(bookingCode));
                model.addAttribute("checkInSuccess", true);
            } else {
                model.addAttribute("error", "Check-In failed. Booking may already be completed or cancelled.");
            }
        } catch (Exception e) {
            model.addAttribute("error", "Error: " + e.getMessage());
        }
        return "operator/checkin";
    }

    @GetMapping("/checkout")
    public String checkOutPage() {
        return "operator/checkout";
    }

    @PostMapping("/checkout")
    public String processCheckOut(@RequestParam("bookingCode") String bookingCode,
            @RequestParam("paymentMethod") PaymentMethod paymentMethod,
            Model model) {
        try {
            bookingService.checkOut(bookingCode, paymentMethod);
            model.addAttribute("msg", "Check-Out Successful!");
        } catch (Exception e) {
            model.addAttribute("error", "Error checking out: " + e.getMessage());
        }
        return "operator/checkout";
    }

    @GetMapping("/slotmap")
    public String slotMap(Model model) {
        model.addAttribute("slots", parkingService.getAllSlots());
        return "operator/slotmap";
    }
}
