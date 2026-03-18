package com.smartparking.controller;

import com.smartparking.entity.*;
import com.smartparking.service.BookingService;
import com.smartparking.service.ParkingService;
import com.smartparking.service.UserService;
import com.smartparking.service.NotificationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    @Autowired
    private ParkingService parkingService;

    @Autowired
    private BookingService bookingService;

    @Autowired
    private com.smartparking.service.PdfInvoiceService pdfInvoiceService;

    @Autowired
    private NotificationService notificationService;

    @GetMapping("/downloadInvoice/{id}")
    public void downloadInvoice(@PathVariable Long id, jakarta.servlet.http.HttpServletResponse response) {
        try {
            Booking booking = bookingService.findById(id);
            if (booking != null && booking.getStatus() == BookingStatus.COMPLETED) {
                response.setContentType("application/pdf");
                String headerKey = "Content-Disposition";
                String headerValue = "attachment; filename=Invoice_" + booking.getBookingCode() + ".pdf";
                response.setHeader(headerKey, headerValue);

                pdfInvoiceService.generateInvoice(booking, response);
            }
        } catch (Exception e) {
            System.err.println("Error generating PDF: " + e.getMessage());
        }
    }

    @GetMapping("/dashboard")
    public String dashboard(Authentication authentication, Model model) {
        User user = userService.findByEmail(authentication.getName());
        model.addAttribute("user", user);
        model.addAttribute("mall", parkingService.getMall());
        model.addAttribute("unreadCount", notificationService.getUnreadCount(user));
        model.addAttribute("notifications", notificationService.getUserNotifications(user).stream().limit(5).toList());

        List<Booking> bookings = bookingService.findUserBookings(user);
        List<BookingDTO> activeBookings = bookingService.convertToDTO(
                bookings.stream()
                        .filter(b -> b.getStatus() == BookingStatus.ACTIVE || b.getStatus() == BookingStatus.PENDING)
                        .toList());
        model.addAttribute("activeBookings", activeBookings);

        List<BookingDTO> pastBookings = bookingService.convertToDTO(
                bookings.stream()
                        .filter(b -> b.getStatus() == BookingStatus.COMPLETED
                                || b.getStatus() == BookingStatus.CANCELLED)
                        .toList());
        model.addAttribute("pastBookings", pastBookings);

        long totalMinutes = bookings.stream()
                .filter(b -> b.getStatus() == BookingStatus.COMPLETED && b.getActualEntry() != null
                        && b.getActualExit() != null)
                .mapToLong(b -> java.time.Duration.between(b.getActualEntry(), b.getActualExit()).toMinutes())
                .sum();
        double totalStayHours = Math.round((totalMinutes / 60.0) * 10) / 10.0;
        model.addAttribute("totalStayHours", totalStayHours);

        List<Vehicle> vehicles = userService.getUserVehicles(user);
        model.addAttribute("vehicles", vehicles);

        return "user/dashboard";
    }

    @GetMapping("/slots")
    public String viewSlots(Authentication authentication, Model model) {
        User user = userService.findByEmail(authentication.getName());
        model.addAttribute("floors", parkingService.getAllFloors());
        model.addAttribute("slots", parkingService.getAllSlots());
        
        // Get user's favorite slot IDs
        List<Long> favoriteSlotIds = parkingService.getUserFavorites(user).stream()
                .map(f -> f.getSlot().getId())
                .toList();
        model.addAttribute("favoriteSlotIds", favoriteSlotIds);
        
        // Notifications
        model.addAttribute("unreadCount", notificationService.getUnreadCount(user));
        model.addAttribute("notifications", notificationService.getUserNotifications(user).stream().limit(5).toList());
        
        return "user/slots";
    }

    @PostMapping("/slots/favorite/{id}")
    @ResponseBody
    public String toggleFavorite(@PathVariable Long id, Authentication authentication) {
        User user = userService.findByEmail(authentication.getName());
        boolean added = parkingService.toggleFavorite(user, id);
        return added ? "added" : "removed";
    }

    @GetMapping("/book")
    public String bookSlotPage(@RequestParam("slotId") Long slotId, Authentication authentication, Model model) {
        User user = userService.findByEmail(authentication.getName());
        model.addAttribute("user", user);
        model.addAttribute("slot", parkingService.getSlotById(slotId).orElseThrow());
        model.addAttribute("vehicles", userService.getUserVehicles(user));
        return "user/book";
    }

    @PostMapping("/book")
    public String confirmBooking(@RequestParam("slotId") Long slotId,
            @RequestParam("vehicleId") Long vehicleId,
            @RequestParam("duration") int duration,
            @RequestParam("bookingDate") String dateStr,
            @RequestParam("startTime") String timeStr,
            Authentication authentication, Model model) {
        try {
            User user = userService.findByEmail(authentication.getName());
            java.time.LocalDateTime startTime = java.time.LocalDateTime.of(
                    java.time.LocalDate.parse(dateStr),
                    java.time.LocalTime.parse(timeStr));

            if (startTime.isBefore(java.time.LocalDateTime.now().minusMinutes(1))) {
                throw new RuntimeException("Cannot book for a past date/time");
            }

            bookingService.bookSlot(user, vehicleId, slotId, startTime, duration);
            return "redirect:/user/mybookings?success=true";
        } catch (Exception e) {
            return "redirect:/user/slots?error="
                    + java.net.URLEncoder.encode(e.getMessage(), java.nio.charset.StandardCharsets.UTF_8);
        }
    }

    @GetMapping("/mybookings")
    public String myBookings(Authentication authentication, Model model) {
        User user = userService.findByEmail(authentication.getName());
        List<Booking> rawBookings = bookingService.findUserBookings(user);
        List<BookingDTO> bookingDTOs = bookingService.convertToDTO(rawBookings);
        model.addAttribute("bookings", bookingDTOs);

        // Collect all active/pending booked slot numbers for highlighting on the map
        List<String> myActiveSlots = rawBookings.stream()
                .filter(b -> b.getStatus() == BookingStatus.ACTIVE || b.getStatus() == BookingStatus.PENDING)
                .filter(b -> b.getSlot() != null)
                .map(b -> b.getSlot().getSlotNumber())
                .toList();
        model.addAttribute("myActiveSlots", myActiveSlots);

        // Pass floor and slot data for the live map
        model.addAttribute("floors", parkingService.getAllFloors());
        model.addAttribute("slots", parkingService.getAllSlots());
        
        // Notifications for the bell
        model.addAttribute("unreadCount", notificationService.getUnreadCount(user));
        model.addAttribute("notifications", notificationService.getUserNotifications(user).stream().limit(5).toList());
        
        return "user/mybookings";
    }

    @PostMapping("/extendBooking")
    public String extendBooking(@RequestParam("bookingId") Long bookingId,
            @RequestParam("minutes") int minutes,
            Authentication authentication) {
        User user = userService.findByEmail(authentication.getName());
        bookingService.extendBooking(bookingId, user, minutes);
        return "redirect:/user/dashboard?success=extended";
    }

    @PostMapping("/addMoney")
    public String addMoney(@RequestParam("amount") Double amount, Authentication authentication) {
        User user = userService.findByEmail(authentication.getName());
        userService.addBalance(user, amount);
        return "redirect:/user/dashboard?success=balance_added";
    }

    @PostMapping("/cancelBooking")
    public String cancelBooking(@RequestParam("bookingId") Long bookingId, Authentication authentication) {
        User user = userService.findByEmail(authentication.getName());
        bookingService.cancelBooking(bookingId, user);
        return "redirect:/user/mybookings";
    }

    @GetMapping("/profile")
    public String profile(Authentication authentication, Model model) {
        User user = userService.findByEmail(authentication.getName());
        model.addAttribute("user", user);
        model.addAttribute("vehicles", userService.getUserVehicles(user));
        return "user/profile";
    }

    @PostMapping("/uploadProfilePhoto")
    public String uploadProfilePhoto(@RequestParam("photo") org.springframework.web.multipart.MultipartFile file,
            Authentication authentication) {
        if (!file.isEmpty()) {
            try {
                User user = userService.findByEmail(authentication.getName());
                String fileName = user.getId() + "_" + System.currentTimeMillis() + "_" + file.getOriginalFilename();
                String uploadPath = "src/main/resources/static/uploads/profile/";

                java.io.File dir = new java.io.File(uploadPath);
                if (!dir.exists())
                    dir.mkdirs();

                java.nio.file.Path path = java.nio.file.Paths.get(uploadPath + fileName);
                java.nio.file.Files.copy(file.getInputStream(), path,
                        java.nio.file.StandardCopyOption.REPLACE_EXISTING);

                userService.updateProfileImage(user, fileName);
                return "redirect:/user/profile?success=photo_updated";
            } catch (Exception e) {
                return "redirect:/user/profile?error=upload_failed";
            }
        }
        return "redirect:/user/profile?error=empty_file";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@ModelAttribute User updatedUser, Authentication authentication) {
        User user = userService.findByEmail(authentication.getName());
        updatedUser.setId(user.getId()); // ensure we update current user
        userService.updateUserProfile(updatedUser);
        return "redirect:/user/profile?success=profile";
    }

    @PostMapping("/profile/password")
    public String changePassword(@RequestParam("oldPassword") String oldPassword,
            @RequestParam("newPassword") String newPassword,
            Authentication authentication, Model model) {
        User user = userService.findByEmail(authentication.getName());
        if (userService.updatePassword(user, oldPassword, newPassword)) {
            return "redirect:/user/profile?success=password";
        }
        return "redirect:/user/profile?error=password";
    }

    @PostMapping("/vehicle/add")
    public String addVehicle(@ModelAttribute Vehicle vehicle, Authentication authentication) {
        User user = userService.findByEmail(authentication.getName());
        userService.addVehicle(vehicle, user);
        return "redirect:/user/profile?success=vehicle";
    }

    @PostMapping("/vehicle/delete")
    public String deleteVehicle(@RequestParam("id") Long vehicleId, Authentication authentication) {
        User user = userService.findByEmail(authentication.getName());
        userService.deleteVehicle(vehicleId, user);
        return "redirect:/user/profile?success=vehicle_delete";
    }

    @GetMapping("/wallet")
    public String viewWallet(Authentication authentication, Model model) {
        User user = userService.findByEmail(authentication.getName());
        model.addAttribute("user", user);
        model.addAttribute("transactions", userService.getUserTransactions(user));
        
        // Needed for the nav bell
        model.addAttribute("unreadCount", notificationService.getUnreadCount(user));
        model.addAttribute("notifications", notificationService.getUserNotifications(user).stream().limit(5).toList());
        
        return "user/wallet";
    }
}
