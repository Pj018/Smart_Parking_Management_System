<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Wallet Passbook | Smart Park</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-teal: #2dd4bf;
            --bg-dark: #0f172a;
            --bg-card: #1e293b;
            --text-main: #f8fafc;
            --text-secondary: #94a3b8;
            --success: #22c55e;
            --danger: #ef4444;
        }
        body { background-color: var(--bg-dark); font-family: 'Plus Jakarta Sans', sans-serif; color: var(--text-main); margin:0; padding:0; }
        header { background: rgba(30, 41, 59, 0.8); backdrop-filter: blur(10px); padding: 15px 8%; display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid rgba(255,255,255,0.05); }
        .logo { font-size: 20px; font-weight: 800; color: var(--primary-teal); text-decoration: none; }
        nav { display: flex; gap: 20px; }
        nav a { color: var(--text-secondary); text-decoration: none; font-weight: 600; font-size: 14px; transition: 0.3s; }
        nav a:hover { color: var(--primary-teal); }

        .container { padding: 40px 8%; max-width: 1100px; margin: auto; }
        .wallet-header { background: linear-gradient(135deg, #0d9488 0%, #0f172a 100%); padding: 40px; border-radius: 20px; margin-bottom: 30px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 10px 30px rgba(0,0,0,0.2); }
        .balance-info h2 { font-size: 14px; text-transform: uppercase; color: rgba(255,255,255,0.7); margin: 0; }
        .balance-info .amount { font-size: 48px; font-weight: 800; margin: 10px 0; }
        .btn-topup { background: white; color: #0d9488; border: none; padding: 12px 30px; border-radius: 10px; font-weight: 800; cursor: pointer; transition: 0.3s; }
        .btn-topup:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(255,255,255,0.2); }

        .tx-card { background: var(--bg-card); border-radius: 15px; padding: 25px; border: 1px solid rgba(255,255,255,0.05); }
        .tx-card h3 { margin-top: 0; font-size: 18px; margin-bottom: 20px; display: flex; align-items: center; gap: 10px; }
        
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; color: var(--text-secondary); font-size: 12px; text-transform: uppercase; padding: 15px 10px; border-bottom: 1px solid rgba(255,255,255,0.1); }
        td { padding: 20px 10px; border-bottom: 1px solid rgba(255,255,255,0.05); font-size: 14px; }
        
        .tx-type { padding: 4px 10px; border-radius: 6px; font-size: 11px; font-weight: 800; }
        .type-TOPUP { background: rgba(34, 197, 94, 0.1); color: var(--success); }
        .type-PAYMENT { background: rgba(239, 68, 68, 0.1); color: var(--danger); }
        .type-REFUND { background: rgba(45, 212, 191, 0.1); color: var(--primary-teal); }
        
        .amount-pos { color: var(--success); font-weight: 700; }
        .amount-neg { color: var(--danger); font-weight: 700; }
        
        .empty-state { text-align: center; padding: 50px; opacity: 0.5; }
    </style>
</head>
<body>
    <header>
        <a href="/user/dashboard" class="logo">PARKWARE</a>
        <nav>
            <a href="/user/dashboard">Dashboard</a>
            <a href="/user/mybookings">My Bookings</a>
            <a href="/user/wallet" style="color:var(--primary-teal);">Wallet</a>
            <a href="/user/profile">Profile</a>
        </nav>
    </header>

    <div class="container">
        <div class="wallet-header">
            <div class="balance-info">
                <h2>Total Balance</h2>
                <div class="amount">₹ ${user.balance != null ? user.balance : '0.00'}</div>
                <div style="font-size: 12px; opacity: 0.7;">Account Linked: ${user.email}</div>
            </div>
            <button class="btn-topup" onclick="window.location.href='/user/dashboard#topup'">+ Add Money</button>
        </div>

        <div class="tx-card">
            <h3><i class="fa-solid fa-receipt"></i> Transaction History</h3>
            <c:if test="${not empty transactions}">
                <table>
                    <thead>
                        <tr>
                            <th>Date & Time</th>
                            <th>Description</th>
                            <th>Reference</th>
                            <th>Type</th>
                            <th>Amount</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="tx" items="${transactions}">
                            <tr>
                                <td>${tx.timestamp}</td>
                                <td>${tx.description}</td>
                                <td style="font-family: monospace; color: var(--primary-teal);">${tx.referenceId}</td>
                                <td><span class="tx-type type-${tx.type}">${tx.type}</span></td>
                                <td class="${tx.amount > 0 ? 'amount-pos' : 'amount-neg'}">
                                    ${tx.amount > 0 ? '+' : ''}${tx.amount}
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
            <c:if test="${empty transactions}">
                <div class="empty-state">
                    <i class="fa-solid fa-ghost" style="font-size: 40px; margin-bottom: 10px;"></i>
                    <p>No transactions found in your history.</p>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>
