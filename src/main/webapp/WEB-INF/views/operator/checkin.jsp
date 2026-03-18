<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gate Check-In | Parkware</title>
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

        .page-layout {
            padding: 60px 8%;
            max-width: 1300px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 400px 1fr;
            gap: 40px;
        }

        @media (max-width: 1024px) {
            .page-layout {
                grid-template-columns: 1fr;
            }
        }

        .glass-card {
            background: var(--bg-card);
            backdrop-filter: blur(20px);
            border: var(--border-glow);
            border-radius: 24px;
            padding: 40px;
            height: fit-content;
        }

        .scan-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .qr-hero {
            width: 80px;
            height: 80px;
            background: rgba(45, 212, 191, 0.1);
            color: var(--primary-teal);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            margin: 0 auto 20px;
            box-shadow: var(--neon-glow);
        }

        .cyber-input {
            width: 100%;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 16px;
            border-radius: 14px;
            color: var(--white);
            font-size: 18px;
            text-align: center;
            letter-spacing: 2px;
            margin-bottom: 20px;
            font-family: 'Outfit', sans-serif;
        }

        .cyber-input:focus {
            outline: none;
            border-color: var(--primary-teal);
            box-shadow: 0 0 15px rgba(45, 212, 191, 0.1);
        }

        .btn-action {
            width: 100%;
            background: var(--primary-teal);
            color: var(--bg-dark);
            border: none;
            padding: 16px;
            border-radius: 14px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1px;
            cursor: pointer;
            transition: var(--transition);
        }

        .btn-action:hover {
            transform: translateY(-2px);
            box-shadow: var(--neon-glow);
            background: var(--white);
        }

        .direction-board {
            background: rgba(0,0,0,0.2);
            border-radius: 18px;
            padding: 30px;
            margin-top: 25px;
        }

        .dir-item {
            display: flex;
            align-items: center;
            gap: 20px;
            padding: 15px 0;
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }

        .dir-item:last-child { border: none; }

        .dir-icon {
            width: 45px;
            height: 45px;
            background: rgba(45, 212, 191, 0.1);
            color: var(--primary-teal);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .dir-val {
            font-size: 20px;
            font-weight: 800;
            color: var(--white);
        }

        .dir-label {
            font-size: 11px;
            color: var(--text-secondary);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .gate-status {
            text-align: center;
            padding: 40px;
            border-radius: 24px;
            border: 2px dashed rgba(255,255,255,0.1);
        }

        .gate-open {
            background: rgba(16, 185, 129, 0.1);
            border: 2px solid #10b981;
            box-shadow: 0 0 30px rgba(16, 185, 129, 0.2);
        }

        .error-msg {
            background: rgba(244, 63, 94, 0.1);
            color: #f43f5e;
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 20px;
            font-weight: 600;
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
            <a href="/operator/checkin" class="active">Check-In</a>
            <a href="/operator/checkout">Check-Out</a>
            <a href="/operator/slotmap">Slot Map</a>
            <a href="/operator/profile">Profile</a>
            <a href="/auth/logout" style="color: #f43f5e;"><i class="fa-solid fa-power-off"></i> Logout</a>
        </div>
    </nav>

            <div class="page-layout">
        <div class="glass-card">
            <div class="scan-header">
                <div class="qr-hero"><i class="fa-solid fa-qrcode"></i></div>
                <h2>Gate Check-In</h2>
                <p style="color: var(--text-secondary); font-size: 14px;">Scan QR or Enter Booking ID</p>
            </div>

            <c:if test="${not empty error}">
                <div class="error-msg"><i class="fa-solid fa-triangle-exclamation"></i> ${error}</div>
            </c:if>

            <form action="/operator/checkin" method="post">
                <input type="text" name="bookingCode" class="cyber-input" placeholder="PKG-XXXX-XXXX" 
                       value="${param.bookingCode}" required autofocus autocomplete="off">
                <button type="submit" class="btn-action">Authorize Entry</button>
            </form>

            <c:if test="${checkInSuccess || alreadyCheckedIn}">
                <a href="/operator/checkin" style="display: block; text-align: center; margin-top: 20px; color: var(--text-secondary); text-decoration: none; font-size: 14px; font-weight: 700;">
                    <i class="fa-solid fa-rotate-left"></i> NEW SCAN
                </a>
            </c:if>
        </div>

        <div class="gate-status ${checkInSuccess ? 'gate-open' : ''}">
            <c:if test="${checkInSuccess}">
                <div style="text-align: center;">
                    <div style="font-size: 48px; color: #10b981; margin-bottom: 15px;"><i class="fa-solid fa-door-open"></i></div>
                    <h2 style="font-family: 'Outfit'; letter-spacing: 2px;">GATE OPEN</h2>
                    <p style="color: #10b981; font-weight: 700;">CHECK-IN AUTHORIZED</p>
                </div>

                <div class="direction-board">
                    <div class="dir-item">
                        <div class="dir-icon"><i class="fa-solid fa-elevator"></i></div>
                        <div>
                            <div class="dir-label">Level</div>
                            <div class="dir-val">${booking.slot.zone.floor.name}</div>
                        </div>
                    </div>
                    <div class="dir-item">
                        <div class="dir-icon"><i class="fa-solid fa-signs-post"></i></div>
                        <div>
                            <div class="dir-label">Zone</div>
                            <div class="dir-val">${booking.slot.zone.name} (${booking.slot.zone.type})</div>
                        </div>
                    </div>
                    <div class="dir-item">
                        <div class="dir-icon" style="background: var(--primary-teal); color: var(--bg-dark);"><i class="fa-solid fa-square-parking"></i></div>
                        <div>
                            <div class="dir-label">Assigned Slot</div>
                            <div class="dir-val" style="font-size: 28px; color: var(--primary-teal);">${booking.slot.slotNumber}</div>
                        </div>
                    </div>
                </div>

                <div style="margin-top: 30px; padding: 20px; background: rgba(255,255,255,0.05); border-radius: 12px; display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <div class="dir-label">Vehicle Plate</div>
                        <div style="font-weight: 700;">${booking.vehicle.plateNumber}</div>
                    </div>
                    <div style="text-align: right;">
                        <div class="dir-label">Authorized User</div>
                        <div style="font-weight: 700;">${booking.user.name}</div>
                    </div>
                </div>
            </c:if>

            <c:if test="${alreadyCheckedIn}">
                <div style="text-align: center;">
                    <div style="font-size: 48px; color: #f59e0b; margin-bottom: 15px;"><i class="fa-solid fa-circle-exclamation"></i></div>
                    <h2 style="font-family: 'Outfit'; color: #fbbf24;">DUPLICATE ENTRY</h2>
                    <p style="color: #f59e0b;">VEHICLE ALREADY INSIDE</p>
                </div>
                <div class="direction-board" style="border-color: #f59e0b;">
                    <div class="dir-item">
                        <div class="dir-icon" style="color: #fbbf24;"><i class="fa-solid fa-location-dot"></i></div>
                        <div>
                            <div class="dir-label">Current Location</div>
                            <div class="dir-val">${booking.slot.slotNumber} (${booking.slot.zone.floor.name})</div>
                        </div>
                    </div>
                </div>
            </c:if>

            <c:if test="${empty booking && empty error}">
                <div style="opacity: 0.3;">
                    <i class="fa-solid fa-satellite-dish" style="font-size: 64px; margin-bottom: 20px;"></i>
                    <h3>AWAITING SYSTEM SIGNAL</h3>
                    <p>Scanner Active | Ready for Authorization</p>
                </div>
            </c:if>

            <c:if test="${not empty error && empty booking}">
                <div style="text-align: center; color: #f43f5e;">
                    <i class="fa-solid fa-ban" style="font-size: 64px; margin-bottom: 20px;"></i>
                    <h3 style="font-family: 'Outfit';">ACCESS DENIED</h3>
                    <p>Invalid Credentials or Expired Ticket</p>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>