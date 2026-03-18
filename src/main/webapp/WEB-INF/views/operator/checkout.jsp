<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vehicle Check-Out | Parkware</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@500;600;700;800&family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-teal: #2dd4bf;
            --secondary-teal: #0f766e;
            --text-main: #f8fafc;
            --text-secondary: #94a3b8;
            --bg-dark: #020617;
            --bg-card: rgba(15, 23, 42, 0.6);
            --white: #ffffff;
            --transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            --neon-glow: 0 0 20px rgba(45, 212, 191, 0.4);
            --border-glow: 1px solid rgba(45, 212, 191, 0.1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: var(--bg-dark);
            color: var(--text-main);
            min-height: 100vh;
        }

        /* --- Navigation --- */
        nav {
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: rgba(255, 255, 255, 0.02);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        .logo-container {
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .logo-icon {
            width: 35px;
            height: 35px;
            background: linear-gradient(135deg, var(--primary-teal) 0%, var(--secondary-teal) 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--white);
            border-radius: 8px;
            font-size: 16px;
        }

        .logo-text {
            font-family: 'Outfit', sans-serif;
            font-size: 20px;
            font-weight: 800;
            color: var(--white);
            letter-spacing: -0.5px;
        }

        .nav-links {
            display: flex;
            gap: 25px;
            align-items: center;
        }

        .nav-links a {
            text-decoration: none;
            color: rgba(255, 255, 255, 0.6);
            font-weight: 600;
            transition: var(--transition);
            font-size: 14px;
        }

        .nav-links a:hover, .nav-links a.active {
            color: var(--primary-teal);
        }

        .container {
            padding: 80px 8%;
            max-width: 600px;
            margin: 0 auto;
        }

        .glass-card {
            background: var(--bg-card);
            backdrop-filter: blur(20px);
            border: var(--border-glow);
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }

        .header-section {
            text-align: center;
            margin-bottom: 35px;
        }

        .icon-circle {
            width: 80px;
            height: 80px;
            background: rgba(45, 212, 191, 0.1);
            color: var(--primary-teal);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            margin: 0 auto 20px;
            box-shadow: var(--neon-glow);
        }

        h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 28px;
            margin-bottom: 10px;
        }

        .cyber-input, .cyber-select {
            width: 100%;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 18px;
            border-radius: 16px;
            color: var(--white);
            font-size: 16px;
            margin-bottom: 20px;
            transition: var(--transition);
            font-family: inherit;
        }

        .cyber-input:focus, .cyber-select:focus {
            outline: none;
            border-color: var(--primary-teal);
            box-shadow: 0 0 15px rgba(45, 212, 191, 0.1);
        }

        .cyber-input { text-align: center; letter-spacing: 1px; }

        .btn-action {
            width: 100%;
            background: var(--primary-teal);
            color: var(--bg-dark);
            border: none;
            padding: 18px;
            border-radius: 16px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            cursor: pointer;
            transition: var(--transition);
        }

        .btn-action:hover {
            transform: translateY(-2px);
            box-shadow: var(--neon-glow);
            background: var(--white);
        }

        .alert {
            padding: 20px;
            border-radius: 16px;
            margin-bottom: 30px;
            text-align: center;
            font-weight: 600;
        }

        .alert-success {
            background: rgba(16, 185, 129, 0.1);
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.2);
        }

        .alert-error {
            background: rgba(244, 63, 94, 0.1);
            color: #f43f5e;
            border: 1px solid rgba(244, 63, 94, 0.2);
        }
    </style>
</head>
<body>
    <nav>
        <a href="/operator/dashboard" class="logo-container">
            <div class="logo-icon"><i class="fa-solid fa-bolt"></i></div>
            <div class="logo-text">PARKWARE</div>
        </a>
        <div class="nav-links">
            <a href="/operator/dashboard">Dashboard</a>
            <a href="/operator/checkin">Check-In</a>
            <a href="/operator/checkout" class="active">Check-Out</a>
            <a href="/operator/slotmap">Slot Map</a>
            <a href="/operator/profile">Profile</a>
            <a href="/auth/logout" style="color: #f43f5e;"><i class="fa-solid fa-power-off"></i> Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="glass-card">
            <div class="header-section">
                <div class="icon-circle"><i class="fa-solid fa-right-from-bracket"></i></div>
                <h2>Vehicle Check-Out</h2>
                <p style="color: var(--text-secondary); font-size: 14px;">Process exit and collect payments</p>
            </div>

            <c:if test="${not empty msg}">
                <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> ${msg}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="alert alert-error"><i class="fa-solid fa-triangle-exclamation"></i> ${error}</div>
            </c:if>

            <form action="/operator/checkout" method="post">
                <div style="margin-bottom: 25px;">
                    <label style="display: block; font-size: 11px; font-weight: 700; color: var(--text-secondary); text-transform: uppercase; margin-bottom: 8px; letter-spacing: 1px;">Booking ID</label>
                    <input type="text" name="bookingCode" class="cyber-input" placeholder="PKG-XXXX-XXXX" required autofocus autocomplete="off">
                </div>

                <div style="margin-bottom: 30px;">
                    <label style="display: block; font-size: 11px; font-weight: 700; color: var(--text-secondary); text-transform: uppercase; margin-bottom: 8px; letter-spacing: 1px;">Payment Method</label>
                    <select name="paymentMethod" class="cyber-select">
                        <option value="UPI">UPI Digital Transfer</option>
                        <option value="CASH">Physical Cash</option>
                        <option value="CARD">Credit/Debit Card</option>
                    </select>
                </div>

                <button type="submit" class="btn-action">Synchronize & Release Slot</button>
            </form>
        </div>
    </div>
</body>
</html>