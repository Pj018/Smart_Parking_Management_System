package com.smartparking.service;

import com.smartparking.entity.Role;
import com.smartparking.entity.User;
import com.smartparking.entity.Vehicle;
import com.smartparking.repository.UserRepository;
import com.smartparking.repository.VehicleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.smartparking.entity.WalletTransaction;
import com.smartparking.repository.WalletTransactionRepository;
import java.time.LocalDateTime;
import java.util.List;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private VehicleRepository vehicleRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Autowired
    private NotificationService notificationService;

    @Autowired
    private WalletTransactionRepository transactionRepository;

    public User saveUser(User user) {
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        return userRepository.save(user);
    }

    public User findByEmail(String email) {
        return userRepository.findByEmail(email).orElse(null);
    }

    public List<User> findAllUsers() {
        return userRepository.findAll();
    }

    @Transactional
    public void toggleUserStatus(Long userId) {
        User user = userRepository.findById(userId).orElseThrow();
        if (user.getRole() != Role.ADMIN) {
            user.setActive(!user.isActive());
            userRepository.save(user);
        }
    }

    public boolean updatePassword(User user, String oldPassword, String newPassword) {
        if (passwordEncoder.matches(oldPassword, user.getPassword())) {
            user.setPassword(passwordEncoder.encode(newPassword));
            userRepository.save(user);

            // Send Security Alert
            notificationService.sendNotification(
                user,
                "🔒 Security Alert: Password Changed",
                "Hi " + user.getName() + ",\n\nYour Smart Parking account password was just changed.\n\n" +
                "If you did this, you can safely ignore this email.\n" +
                "If you did NOT make this change, please contact support or reset your password immediately.",
                "SYSTEM"
            );

            return true;
        }
        return false;
    }

    public void updateUserProfile(User updatedUser) {
        User existingUser = userRepository.findById(updatedUser.getId()).orElseThrow();
        existingUser.setName(updatedUser.getName());
        existingUser.setPhone(updatedUser.getPhone());
        userRepository.save(existingUser);
    }

    @Transactional
    public void updateProfileImage(User user, String fileName) {
        User existingUser = userRepository.findById(user.getId()).orElseThrow();
        existingUser.setProfileImage(fileName);
        userRepository.save(existingUser);
    }

    public List<Vehicle> getUserVehicles(User user) {
        return vehicleRepository.findByUser(user);
    }

    public void addVehicle(Vehicle vehicle, User user) {
        vehicle.setUser(user);
        vehicleRepository.save(vehicle);

        // Send Security Alert
        notificationService.sendNotification(
            user,
            "🚗 Vehicle Added: " + vehicle.getPlateNumber(),
            "Hi " + user.getName() + ",\n\n" +
            "A new vehicle has been linked to your Smart Parking account.\n\n" +
            "Vehicle details:\n" +
            "Type: " + vehicle.getType() + "\n" +
            "Brand: " + vehicle.getBrand() + "\n" +
            "Plate Number: " + vehicle.getPlateNumber() + "\n\n" +
            "If you did not add this vehicle, please secure your account immediately.",
            "SYSTEM"
        );
    }

    @Transactional
    public void deleteVehicle(Long vehicleId, User user) {
        Vehicle vehicle = vehicleRepository.findById(vehicleId).orElse(null);
        if (vehicle != null && vehicle.getUser().getId().equals(user.getId())) {
            String plate = vehicle.getPlateNumber();
            String brand = vehicle.getBrand();
            
            vehicleRepository.delete(vehicle);

            // Send Security Alert
            notificationService.sendNotification(
                user,
                "🚗 Vehicle Removed: " + plate,
                "Hi " + user.getName() + ",\n\n" +
                "The following vehicle has been removed from your Smart Parking account:\n\n" +
                "Brand: " + brand + "\n" +
                "Plate Number: " + plate + "\n\n" +
                "You will no longer be able to book parking slots for this vehicle.",
                "SYSTEM"
            );
        }
    }

    public boolean vehiclePlateExists(String plateNumber) {
        return vehicleRepository.findByPlateNumber(plateNumber).isPresent();
    }

    @Transactional
    public void addBalance(User user, Double amount) {
        User existingUser = userRepository.findById(user.getId()).orElseThrow();
        double currentBalance = existingUser.getBalance() != null ? existingUser.getBalance() : 0.0;
        existingUser.setBalance(currentBalance + amount);
        userRepository.save(existingUser);

        // Create Wallet Transaction Record
        WalletTransaction tx = new WalletTransaction();
        tx.setUser(existingUser);
        tx.setAmount(amount);
        tx.setType(WalletTransaction.TransactionType.TOPUP);
        tx.setDescription("Wallet Top-up");
        tx.setTimestamp(LocalDateTime.now());
        tx.setReferenceId("TXN-" + System.currentTimeMillis());
        transactionRepository.save(tx);

        // Send Wallet Notification
        notificationService.sendNotification(
            existingUser,
            "💰 Funds Added",
            "Your wallet has been credited with Rs " + amount + ". Your new balance is Rs " + existingUser.getBalance(),
            "BALANCE"
        );
    }

    @Transactional
    public void deductBalance(User user, Double amount, String description, String referenceId) {
        User existingUser = userRepository.findById(user.getId()).orElseThrow();
        if (existingUser.getBalance() < amount) {
            throw new RuntimeException("Insufficient balance");
        }
        existingUser.setBalance(existingUser.getBalance() - amount);
        userRepository.save(existingUser);

        // Record Transaction
        WalletTransaction tx = new WalletTransaction();
        tx.setUser(existingUser);
        tx.setAmount(-amount); // negative for deductions
        tx.setType(WalletTransaction.TransactionType.PAYMENT);
        tx.setDescription(description);
        tx.setTimestamp(LocalDateTime.now());
        tx.setReferenceId(referenceId);
        transactionRepository.save(tx);

        // Send Wallet Deduction Notification
        notificationService.sendNotification(
            existingUser,
            "💸 Wallet Deduction: Rs " + amount,
            "Hi " + existingUser.getName() + ",\n\n" +
            "Rs " + amount + " has been deducted from your Smart Parking wallet.\n\n" +
            "Reason: " + description + "\n" +
            "Reference ID: " + referenceId + "\n" +
            "Remaining Balance: Rs " + String.format("%.2f", existingUser.getBalance()) + "\n\n" +
            "If you did not authorize this transaction, please contact support immediately.",
            "BALANCE"
        );
    }

    public List<WalletTransaction> getUserTransactions(User user) {
        return transactionRepository.findByUserOrderByTimestampDesc(user);
    }
    
    @Transactional
    public boolean generatePasswordResetOtp(String email) {
        User user = userRepository.findByEmail(email).orElse(null);
        if (user != null) {
            // Generate 6 digit OTP
            String otp = String.format("%06d", new java.util.Random().nextInt(999999));
            user.setResetOtp(otp);
            user.setOtpExpiry(LocalDateTime.now().plusMinutes(10)); // 10 minutes expiry
            userRepository.save(user);

            // Send OTP via Email
            notificationService.sendNotification(
                user,
                "Password Reset OTP - Smart Parking",
                "Hi " + user.getName() + ",\n\nWe received a request to reset your password.\n\nYour OTP is: " + otp + "\n\nThis OTP is valid for 10 minutes. Do not share this with anyone.\n\nIf you did not request this, please ignore this email.",
                "SYSTEM"
            );
            return true;
        }
        return false;
    }

    public boolean verifyOtp(String email, String otp) {
        User user = userRepository.findByEmail(email).orElse(null);
        if (user != null && user.getResetOtp() != null && user.getResetOtp().equals(otp)) {
            if (user.getOtpExpiry() != null && user.getOtpExpiry().isAfter(LocalDateTime.now())) {
                return true;
            }
        }
        return false;
    }

    @Transactional
    public boolean resetPassword(String email, String otp, String newPassword) {
        if (verifyOtp(email, otp)) {
            User user = userRepository.findByEmail(email).orElse(null);
            if (user != null) {
                user.setPassword(passwordEncoder.encode(newPassword));
                // Clear OTP
                user.setResetOtp(null);
                user.setOtpExpiry(null);
                userRepository.save(user);

                // Send Security Alert
                notificationService.sendNotification(
                    user,
                    "🔒 Security Alert: Password Reset Successful",
                    "Hi " + user.getName() + ",\n\nYour Smart Parking account password has been successfully reset.\n\n" +
                    "If you did this, you can safely ignore this email.\n" +
                    "If you did NOT reset your password, please contact our support team immediately.",
                    "SYSTEM"
                );

                return true;
            }
        }
        return false;
    }

    // --- Registration OTP Logic ---

    @Transactional
    public boolean generateRegistrationOtp(User user) {
        // Generate 6 digit OTP
        String otp = String.format("%06d", new java.util.Random().nextInt(999999));
        user.setResetOtp(otp); // reusing the same fields for simplicity
        user.setOtpExpiry(LocalDateTime.now().plusMinutes(10));
        userRepository.save(user);

        // Send OTP via Email
        notificationService.sendNotification(
            user,
            "Verify Your Email - Smart Parking",
            "Hi " + user.getName() + ",\n\nWelcome to Smart Parking! Please verify your email address to activate your account.\n\nYour OTP is: " + otp + "\n\nThis code is valid for 10 minutes.",
            "SYSTEM"
        );
        return true;
    }

    @Transactional
    public boolean verifyRegistrationOtp(String email, String otp) {
        User user = userRepository.findByEmail(email).orElse(null);
        if (user != null && !user.isActive() && user.getResetOtp() != null && user.getResetOtp().equals(otp)) {
            if (user.getOtpExpiry() != null && user.getOtpExpiry().isAfter(LocalDateTime.now())) {
                user.setActive(true);
                user.setResetOtp(null);
                user.setOtpExpiry(null);
                userRepository.save(user);
                
                // Now send the actual welcome email
                notificationService.sendNotification(
                    user,
                    "Welcome to Smart Parking \uD83D\uDE80",
                    "Hi " + user.getName() + "!\n\nWelcome to Nexus Mall Smart Parking. Your account is ready. You can now book parking slots seamlessly.\n\nYour registered phone number is: " + user.getPhone() + ".\n\nDrive safe!",
                    "SYSTEM"
                );
                return true;
            }
        }
        return false;
    }
}
