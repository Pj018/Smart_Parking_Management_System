<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Live Slot Map | Parkware</title>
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
            padding: 40px 8%;
            max-width: 1400px;
            margin: 0 auto;
        }

        .header-flex {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
        }

        h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 32px;
        }

        .legend {
            display: flex;
            gap: 25px;
            background: var(--bg-card);
            padding: 15px 30px;
            border-radius: 40px;
            border: var(--border-glow);
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .dot {
            width: 12px;
            height: 12px;
            border-radius: 50%;
        }

        .dot.AVAILABLE { background: #10b981; box-shadow: 0 0 10px rgba(16, 185, 129, 0.5); }
        .dot.OCCUPIED { background: #f43f5e; box-shadow: 0 0 10px rgba(244, 63, 94, 0.5); }
        .dot.RESERVED { background: #f59e0b; box-shadow: 0 0 10px rgba(245, 158, 11, 0.5); }

        .glass-card {
            background: var(--bg-card);
            backdrop-filter: blur(20px);
            border: var(--border-glow);
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }

        .slot-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(90px, 1fr));
            gap: 15px;
        }

        .slot {
            aspect-ratio: 2/3;
            background: rgba(45, 212, 191, 0.05);
            border: 1px solid rgba(255,255,255,0.05);
            border-radius: 12px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            gap: 8px;
            transition: var(--transition);
            position: relative;
            overflow: hidden;
        }

        .slot::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 4px;
            background: var(--text-secondary);
            opacity: 0.3;
        }

        .slot.AVAILABLE { border-color: rgba(16, 185, 129, 0.3); }
        .slot.AVAILABLE::before { background: #10b981; opacity: 1; box-shadow: 0 0 10px #10b981; }

        .slot.OCCUPIED { border-color: rgba(244, 63, 94, 0.3); background: rgba(244, 63, 94, 0.05); }
        .slot.OCCUPIED::before { background: #f43f5e; opacity: 1; box-shadow: 0 0 10px #f43f5e; }

        .slot.RESERVED { border-color: rgba(245, 158, 11, 0.3); background: rgba(245, 158, 11, 0.05); }
        .slot.RESERVED::before { background: #f59e0b; opacity: 1; box-shadow: 0 0 10px #f59e0b; }

        .slot-num {
            font-family: 'Outfit';
            font-size: 22px;
            font-weight: 800;
        }

        .slot-status {
            font-size: 9px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: var(--text-secondary);
        }

        .slot.AVAILABLE .slot-status { color: #10b981; }
        .slot.OCCUPIED .slot-status { color: #f43f5e; }
        .slot.RESERVED .slot-status { color: #f59e0b; }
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
            <a href="/operator/checkout">Check-Out</a>
            <a href="/operator/slotmap" class="active">Slot Map</a>
            <a href="/operator/profile">Profile</a>
            <a href="/auth/logout" style="color: #f43f5e;"><i class="fa-solid fa-power-off"></i> Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="header-flex">
            <h2>System Occupancy <span style="color: var(--primary-teal); font-size: 18px; margin-left: 15px;"><i class="fa-solid fa-signal"></i> LIVE UPDATE</span></h2>
            
            <div class="legend">
                <div class="legend-item"><div class="dot AVAILABLE"></div> Available</div>
                <div class="legend-item"><div class="dot RESERVED"></div> Reserved</div>
                <div class="legend-item"><div class="dot OCCUPIED"></div> Occupied</div>
            </div>
        </div>

        <div class="glass-card">
            <div class="slot-grid">
                <c:forEach var="slot" items="${slots}">
                    <div class="slot ${slot.status}">
                        <div class="slot-num">${slot.slotNumber}</div>
                        <div class="slot-status">${slot.status}</div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</body>
</html>