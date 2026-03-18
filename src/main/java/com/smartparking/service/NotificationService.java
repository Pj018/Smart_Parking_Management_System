package com.smartparking.service;

import com.smartparking.entity.Notification;
import com.smartparking.entity.User;
import com.smartparking.repository.NotificationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class NotificationService {

    @Autowired
    private NotificationRepository notificationRepository;

    @Autowired
    private JavaMailSender mailSender;

    public void sendNotification(User user, String title, String message, String type) {
        // 1. Create In-App Notification
        Notification notification = new Notification();
        notification.setUser(user);
        notification.setTitle(title);
        notification.setMessage(message);
        notification.setType(type);
        notificationRepository.save(notification);

        // 2. Real Email Sending
        try {
            SimpleMailMessage mailMessage = new SimpleMailMessage();
            mailMessage.setTo(user.getEmail());
            mailMessage.setSubject(title);
            mailMessage.setText(message);
            mailSender.send(mailMessage);
            
            System.out.println("✅ REAL EMAIL SENT TO: " + user.getEmail());
        } catch (Exception e) {
            System.err.println("❌ FAILED TO SEND EMAIL: " + e.getMessage());
            // Fallback: Continue with in-app notification only
        }
    }

    public List<Notification> getUserNotifications(User user) {
        return notificationRepository.findByUserOrderByCreatedAtDesc(user);
    }

    public long getUnreadCount(User user) {
        return notificationRepository.countByUserAndIsReadFalse(user);
    }

    public void markAsRead(Long id) {
        Notification notification = notificationRepository.findById(id).orElse(null);
        if (notification != null) {
            notification.setRead(true);
            notificationRepository.save(notification);
        }
    }
}
