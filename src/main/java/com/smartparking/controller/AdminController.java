package com.smartparking.controller;

import com.smartparking.entity.BookingDTO;
import com.smartparking.service.BookingService;
import com.smartparking.service.ParkingService;
import com.smartparking.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.smartparking.service.ReportService;
import com.smartparking.service.ReviewService;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired
    private UserService userService;

    @Autowired
    private BookingService bookingService;

    @Autowired
    private ParkingService parkingService;

    @Autowired
    private ReportService reportService;

    @Autowired
    private ReviewService reviewService;

    @ModelAttribute
    public void populateAdminUser(org.springframework.security.core.Authentication authentication, Model model) {
        if (authentication != null && authentication.isAuthenticated()) {
            com.smartparking.entity.User user = userService.findByEmail(authentication.getName());
            model.addAttribute("user", user);
        }
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("totalUsers", userService.findAllUsers().size());
        model.addAttribute("totalBookings", bookingService.findAllBookings().size());
        model.addAttribute("averageRating", reviewService.getAverageRating());
        return "admin/dashboard";
    }

    @GetMapping("/profile")
    public String profile() {
        return "admin/profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@ModelAttribute com.smartparking.entity.User updatedUser, org.springframework.security.core.Authentication authentication) {
        com.smartparking.entity.User user = userService.findByEmail(authentication.getName());
        updatedUser.setId(user.getId());
        userService.updateUserProfile(updatedUser);
        return "redirect:/admin/profile?success=profile";
    }

    @PostMapping("/profile/password")
    public String changePassword(@RequestParam("oldPassword") String oldPassword,
            @RequestParam("newPassword") String newPassword,
            org.springframework.security.core.Authentication authentication) {
        com.smartparking.entity.User user = userService.findByEmail(authentication.getName());
        if (userService.updatePassword(user, oldPassword, newPassword)) {
            return "redirect:/admin/profile?success=password";
        }
        return "redirect:/admin/profile?error=password";
    }

    @PostMapping("/uploadProfilePhoto")
    public String uploadProfilePhoto(@RequestParam("photo") org.springframework.web.multipart.MultipartFile file,
            org.springframework.security.core.Authentication authentication) {
        if (!file.isEmpty()) {
            try {
                com.smartparking.entity.User user = userService.findByEmail(authentication.getName());
                String fileName = "admin_" + user.getId() + "_" + System.currentTimeMillis() + "_" + file.getOriginalFilename();
                String uploadPath = "src/main/resources/static/uploads/profile/";

                java.io.File dir = new java.io.File(uploadPath);
                if (!dir.exists()) dir.mkdirs();

                java.nio.file.Path path = java.nio.file.Paths.get(uploadPath + fileName);
                java.nio.file.Files.copy(file.getInputStream(), path, java.nio.file.StandardCopyOption.REPLACE_EXISTING);

                userService.updateProfileImage(user, fileName);
                return "redirect:/admin/profile?success=photo_updated";
            } catch (Exception e) {
                return "redirect:/admin/profile?error=upload_failed";
            }
        }
        return "redirect:/admin/profile?error=empty_file";
    }

    @GetMapping("/users")
    public String users(Model model) {
        model.addAttribute("users", userService.findAllUsers());
        return "admin/users";
    }

    @PostMapping("/users/toggleStatus")
    public String toggleUserStatus(@RequestParam("id") Long id) {
        userService.toggleUserStatus(id);
        return "redirect:/admin/users";
    }

    @PostMapping("/users/addOperator")
    public String addOperator(@RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("phone") String phone,
            @RequestParam("password") String password) {

        com.smartparking.entity.User operator = new com.smartparking.entity.User();
        operator.setName(name);
        operator.setEmail(email);
        operator.setPhone(phone);
        operator.setPassword(password);
        operator.setRole(com.smartparking.entity.Role.OPERATOR);
        operator.setActive(true);
        operator.setBalance(0.0);
        operator.setCreatedAt(java.time.LocalDateTime.now());

        userService.saveUser(operator);
        return "redirect:/admin/users?success=operator_added";
    }

    @GetMapping("/bookings")
    public String allBookings(Model model) {
        List<BookingDTO> bookings = bookingService.convertToDTO(bookingService.findAllBookings());
        model.addAttribute("bookings", bookings);
        return "admin/bookings";
    }

    @GetMapping("/slots")
    public String manageSlots(Model model) {
        model.addAttribute("slots", parkingService.getAllSlots());
        model.addAttribute("zones", parkingService.getAllZones());
        return "admin/slots";
    }

    @PostMapping("/slots/add")
    public String addSlot(@RequestParam("slotNumber") String slotNumber,
            @RequestParam("vehicleType") com.smartparking.entity.VehicleType vehicleType,
            @RequestParam("zoneId") Long zoneId) {

        com.smartparking.entity.ParkingZone zone = parkingService.getAllZones().stream()
                .filter(z -> z.getId().equals(zoneId))
                .findFirst()
                .orElseThrow();

        com.smartparking.entity.ParkingSlot slot = new com.smartparking.entity.ParkingSlot();
        slot.setSlotNumber(slotNumber);
        slot.setType(vehicleType);
        slot.setStatus(com.smartparking.entity.SlotStatus.AVAILABLE);
        slot.setZone(zone);

        parkingService.saveSlot(slot);
        return "redirect:/admin/slots?success=slot_added";
    }

    @PostMapping("/slots/delete")
    public String deleteSlot(@RequestParam("slotId") Long slotId) {
        boolean deleted = parkingService.deleteSlot(slotId);
        if (deleted) {
            return "redirect:/admin/slots?success=slot_deleted";
        } else {
            return "redirect:/admin/slots?error=deletion_failed";
        }
    }

    @GetMapping("/reports")
    public String reports(Model model) {
        model.addAttribute("revenueData", reportService.getRevenueStats());
        model.addAttribute("peakHourData", reportService.getPeakHourStats());
        model.addAttribute("zoneData", reportService.getZoneStats());
        model.addAttribute("userGrowthData", reportService.getUserGrowthStats());
        return "admin/reports";
    }

    @GetMapping("/reports/export")
    public void exportReports(HttpServletResponse response) throws IOException {
        String csvData = reportService.exportBookingsToCSV();
        response.setContentType("text/csv");
        response.setHeader("Content-Disposition", "attachment; filename=bookings_report.csv");
        response.getWriter().write(csvData);
    }

    @GetMapping("/reviews")
    public String viewReviews(Model model) {
        model.addAttribute("reviews", reviewService.getAllReviews());
        model.addAttribute("avgRating", reviewService.getAverageRating());
        return "admin/reviews";
    }

    @PostMapping("/reviews/delete")
    public String deleteReview(@RequestParam("id") Long id) {
        reviewService.deleteReview(id);
        return "redirect:/admin/reviews?success=review_deleted";
    }
}
