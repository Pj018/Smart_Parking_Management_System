package com.smartparking.repository;

import com.smartparking.entity.User;
import com.smartparking.entity.WalletTransaction;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface WalletTransactionRepository extends JpaRepository<WalletTransaction, Long> {
    List<WalletTransaction> findByUserOrderByTimestampDesc(User user);
}
