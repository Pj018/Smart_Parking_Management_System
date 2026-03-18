package com.smartparking.controller;

import com.smartparking.entity.Role;
import com.smartparking.entity.User;
import com.smartparking.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/auth")
public class AuthController {

    @Autowired
    private UserService userService;


    @GetMapping("/login")
    public String loginPage(@RequestParam(value = "error", required = false) String error,
            @RequestParam(value = "logout", required = false) String logout,
            Model model) {
        if (error != null) {
            model.addAttribute("error", "Invalid email or password!");
        }
        if (logout != null) {
            model.addAttribute("msg", "You've been logged out successfully.");
        }
        return "auth/login";
    }

    @GetMapping("/register")
    public String registerPage() {
        return "auth/register";
    }

    @PostMapping("/register")
    public String registerUser(@ModelAttribute User user, Model model) {
        if (userService.findByEmail(user.getEmail()) != null) {
            model.addAttribute("error", "Email already exists!");
            return "auth/register";
        }
        
        user.setRole(Role.USER); // Default registration is USER
        user.setActive(false); // Make them inactive until OTP verification
        User savedUser = userService.saveUser(user);

        // Generate Registration OTP and send email
        userService.generateRegistrationOtp(savedUser);

        // Redirect to a specific waiting room page for signup
        model.addAttribute("email", savedUser.getEmail());
        model.addAttribute("msg", "Registration successful. Please check your email for the OTP to activate your account.");
        return "auth/verify-signup";
    }

    // --- Signup Verification Flow ---

    @GetMapping("/verify-signup")
    public String verifySignupPage(@RequestParam(value = "email", required = false) String email, Model model) {
        if (email == null) return "redirect:/auth/register";
        model.addAttribute("email", email);
        return "auth/verify-signup";
    }

    @PostMapping("/verify-signup")
    public String handleVerifySignup(@RequestParam("email") String email, @RequestParam("otp") String otp, Model model) {
        if (userService.verifyRegistrationOtp(email, otp)) {
            // User is now active, and the welcome email has been sent inside verifyRegistrationOtp
            model.addAttribute("msg", "Account activated successfully! We've also sent a welcome email. Please login.");
            return "auth/login";
        }
        model.addAttribute("email", email);
        model.addAttribute("error", "Invalid or expired OTP. Please try again.");
        return "auth/verify-signup";
    }

    // --- Forgot Password Flow ---

    @GetMapping("/forgot-password")
    public String forgotPasswordPage() {
        return "auth/forgot-password";
    }

    @PostMapping("/forgot-password")
    public String handleForgotPassword(@RequestParam("email") String email, Model model) {
        if (userService.generatePasswordResetOtp(email)) {
            model.addAttribute("email", email);
            model.addAttribute("msg", "An OTP has been sent to your email.");
            return "auth/verify-otp";
        }
        model.addAttribute("error", "Email not found in our system.");
        return "auth/forgot-password";
    }

    @GetMapping("/verify-otp")
    public String verifyOtpPage(@RequestParam(value = "email", required = false) String email, Model model) {
        if (email == null) return "redirect:/auth/forgot-password";
        model.addAttribute("email", email);
        return "auth/verify-otp";
    }

    @PostMapping("/verify-otp")
    public String handleVerifyOtp(@RequestParam("email") String email, @RequestParam("otp") String otp, Model model) {
        if (userService.verifyOtp(email, otp)) {
            model.addAttribute("email", email);
            model.addAttribute("otp", otp);
            return "auth/reset-password";
        }
        model.addAttribute("email", email);
        model.addAttribute("error", "Invalid or expired OTP.");
        return "auth/verify-otp";
    }

    @GetMapping("/reset-password")
    public String resetPasswordPage(@RequestParam(value = "email", required = false) String email, 
                                    @RequestParam(value = "otp", required = false) String otp, 
                                    Model model) {
        if (email == null || otp == null) return "redirect:/auth/forgot-password";
        model.addAttribute("email", email);
        model.addAttribute("otp", otp);
        return "auth/reset-password";
    }

    @PostMapping("/reset-password")
    public String handleResetPassword(@RequestParam("email") String email, 
                                      @RequestParam("otp") String otp, 
                                      @RequestParam("newPassword") String newPassword, 
                                      Model model) {
        if (userService.resetPassword(email, otp, newPassword)) {
            model.addAttribute("msg", "Password reset successfully. Please login with your new password.");
            return "auth/login";
        }
        model.addAttribute("error", "Failed to reset password. Please try the process again.");
        return "auth/forgot-password";
    }
}
