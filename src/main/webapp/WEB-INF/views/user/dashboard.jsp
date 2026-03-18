<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Dashboard | Smart Park</title>
            <!-- Google Fonts -->
            <link
                href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;800&family=Inter:wght@300;400;600&display=swap"
                rel="stylesheet">
            <!-- Font Awesome -->
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            <style>
                :root {
                    --primary-teal: #0d9488;
                    --secondary-teal: #0f766e;
                    --text-main: #0f172a;
                    --text-secondary: #64748b;
                    --bg-light: #f8fafc;
                    --white: #ffffff;
                    --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                }

                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

                body {
                    font-family: 'Plus Jakarta Sans', sans-serif;
                    background-color: var(--bg-light);
                    color: var(--text-main);
                    line-height: 1.6;
                    min-height: 100vh;
                }

                h1,
                h2,
                h3,
                .nav-logo {
                    font-family: 'Outfit', sans-serif;
                }

                /* --- Navigation --- */
                nav {
                    background: rgba(255, 255, 255, 0.8);
                    backdrop-filter: blur(15px);
                    border-bottom: 1px solid rgba(0, 0, 0, 0.05);
                    padding: 20px 8%;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    position: sticky;
                    top: 0;
                    z-index: 1000;
                }

                .logo-container {
                    display: flex;
                    align-items: center;
                    gap: 10px;
                    text-decoration: none;
                }

                .logo-icon {
                    width: 35px;
                    height: 35px;
                    background: linear-gradient(135deg, var(--text-main) 0%, #1e293b 100%);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    color: var(--white);
                    border-radius: 8px;
                    clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%);
                }

                .logo-text {
                    font-size: 24px;
                    font-weight: 800;
                    color: var(--text-main);
                    letter-spacing: -0.5px;
                }

                .nav-links {
                    display: flex;
                    gap: 30px;
                    align-items: center;
                }

                .nav-links a {
                    text-decoration: none;
                    color: var(--text-secondary);
                    font-weight: 600;
                    transition: var(--transition);
                    font-size: 15px;
                }

                .nav-links a:hover {
                    color: var(--primary-teal);
                }

                .btn-logout {
                    color: #ef4444 !important;
                    border: 1px solid rgba(239, 68, 68, 0.2);
                    padding: 8px 18px;
                    border-radius: 10px;
                    font-size: 14px;
                    transition: var(--transition);
                }

                .btn-logout:hover {
                    background: #ef4444;
                    color: white !important;
                    border-color: #ef4444;
                }

                /* --- Dashboard Layout --- */
                .container {
                    padding: 60px 8%;
                }

                .welcome-section {
                    margin-bottom: 40px;
                }

                .welcome-section h2 {
                    font-size: 36px;
                    font-weight: 800;
                    color: var(--text-main);
                    letter-spacing: -1px;
                }

                .welcome-section p {
                    color: var(--text-secondary);
                    font-size: 16px;
                }

                /* --- Stats Grid --- */
                .stats-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
                    gap: 25px;
                    margin-bottom: 50px;
                }

                .stat-card {
                    background: var(--white);
                    padding: 30px;
                    border-radius: 20px;
                    border: 1px solid rgba(0, 0, 0, 0.03);
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.02);
                    transition: var(--transition);
                    position: relative;
                    overflow: hidden;
                }

                .stat-card:hover {
                    transform: translateY(-5px);
                    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.05);
                }

                .stat-card i {
                    font-size: 24px;
                    color: var(--primary-teal);
                    margin-bottom: 20px;
                    display: block;
                }

                .stat-card h4 {
                    font-size: 13px;
                    color: var(--text-secondary);
                    text-transform: uppercase;
                    letter-spacing: 1px;
                    font-weight: 700;
                    margin-bottom: 8px;
                }

                .stat-card .value {
                    font-size: 32px;
                    font-weight: 800;
                    color: var(--text-main);
                    font-family: 'Outfit', sans-serif;
                }

                /* --- Data Section --- */
                .dashboard-card {
                    background: var(--white);
                    padding: 40px;
                    border-radius: 24px;
                    border: 1px solid rgba(0, 0, 0, 0.03);
                    box-shadow: 0 40px 80px rgba(0, 0, 0, 0.05);
                }

                .card-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 30px;
                }

                .card-header h3 {
                    font-size: 24px;
                    font-weight: 700;
                    color: var(--text-main);
                }

                .btn-action {
                    background: linear-gradient(to right, var(--primary-teal), var(--secondary-teal));
                    color: white;
                    padding: 12px 24px;
                    border-radius: 12px;
                    text-decoration: none;
                    font-weight: 700;
                    font-size: 14px;
                    transition: var(--transition);
                    box-shadow: 0 10px 20px rgba(13, 148, 136, 0.15);
                }

                .btn-action:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 15px 30px rgba(13, 148, 136, 0.2);
                }

                /* --- Tables --- */
                .table-responsive {
                    overflow-x: auto;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                }

                th {
                    text-align: left;
                    padding: 15px 20px;
                    color: var(--text-secondary);
                    font-size: 12px;
                    text-transform: uppercase;
                    letter-spacing: 1.5px;
                    font-weight: 800;
                    border-bottom: 1px solid rgba(0, 0, 0, 0.05);
                }

                td {
                    padding: 20px;
                    font-size: 15px;
                    color: var(--text-main);
                    border-bottom: 1px solid rgba(0, 0, 0, 0.03);
                    font-weight: 500;
                }

                .btn-topup {
                    background: var(--primary-teal);
                    color: white;
                    border: none;
                    width: 32px;
                    height: 32px;
                    border-radius: 50%;
                    cursor: pointer;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    transition: all 0.2s;
                    box-shadow: 0 4px 12px rgba(13, 148, 136, 0.2);
                }

                .btn-topup:hover {
                    transform: scale(1.1);
                    background: #0d8a7f;
                }

                /* Modal Styles */
                .modal {
                    display: none;
                    position: fixed;
                    z-index: 2000;
                    left: 0;
                    top: 0;
                    width: 100%;
                    height: 100%;
                    background: rgba(15, 23, 42, 0.4);
                    backdrop-filter: blur(8px);
                }

                .modal-content {
                    background: white;
                    margin: 10% auto;
                    padding: 35px;
                    border-radius: 24px;
                    width: 420px;
                    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
                    position: relative;
                }

                .modal-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    margin-bottom: 25px;
                }

                .modal-header h2 {
                    margin: 0;
                    font-size: 22px;
                    color: var(--text-main);
                    font-weight: 800;
                }

                .close {
                    cursor: pointer;
                    font-size: 28px;
                    color: var(--text-secondary);
                    line-height: 1;
                }

                .amount-grid {
                    display: grid;
                    grid-template-columns: repeat(3, 1fr);
                    gap: 12px;
                    margin-bottom: 25px;
                }

                .amount-option {
                    padding: 15px 10px;
                    text-align: center;
                    border: 2px solid #f1f5f9;
                    border-radius: 12px;
                    cursor: pointer;
                    font-weight: 700;
                    color: var(--text-main);
                    transition: all 0.2s;
                }

                .amount-option:hover {
                    border-color: var(--primary-teal);
                    color: var(--primary-teal);
                    background: rgba(13, 148, 136, 0.05);
                }

                .amount-option.selected {
                    background: var(--primary-teal);
                    color: white;
                    border-color: var(--primary-teal);
                }

                .input-group {
                    margin-bottom: 25px;
                }

                .input-group label {
                    display: block;
                    margin-bottom: 10px;
                    font-weight: 700;
                    font-size: 14px;
                    color: var(--text-main);
                }

                .input-group input {
                    width: 100%;
                    padding: 14px;
                    border: 1px solid #e2e8f0;
                    border-radius: 12px;
                    font-size: 16px;
                    font-weight: 600;
                    outline: none;
                }

                .input-group input:focus {
                    border-color: var(--primary-teal);
                    box-shadow: 0 0 0 4px rgba(13, 148, 136, 0.1);
                }

                .status-badge {
                    padding: 6px 14px;
                    border-radius: 20px;
                    font-size: 11px;
                    font-weight: 800;
                    text-transform: uppercase;
                    letter-spacing: 0.5px;
                }

                .status-PENDING {
                    background: rgba(245, 158, 11, 0.1);
                    color: #d97706;
                }

                .status-ACTIVE {
                    background: rgba(16, 185, 129, 0.1);
                    color: #059669;
                }

                .status-COMPLETED {
                    background: rgba(100, 116, 139, 0.1);
                    color: #475569;
                }

                .empty-state {
                    text-align: center;
                    padding: 60px 40px;
                    color: var(--text-secondary);
                }

                .empty-state i {
                    font-size: 48px;
                    color: #cbd5e1;
                    margin-bottom: 20px;
                    display: block;
                }

                @media (max-width: 1024px) {
                    .container {
                        padding: 40px 5%;
                    }

                    .nav-logo {
                        font-size: 20px;
                    }
                }

                @media (max-width: 768px) {
                    .nav-links {
                        display: none;
                    }

                    .welcome-section h2 {
                        font-size: 28px;
                    }
                }

                /* --- Tabs --- */
                .dashboard-tabs {
                    display: flex;
                    gap: 30px;
                    margin-bottom: 25px;
                    border-bottom: 1px solid rgba(0, 0, 0, 0.05);
                    padding-bottom: 5px;
                }

                .tab-btn {
                    background: none;
                    border: none;
                    padding: 10px 5px;
                    font-size: 16px;
                    font-weight: 700;
                    color: var(--text-secondary);
                    cursor: pointer;
                    position: relative;
                    transition: var(--transition);
                }

                .tab-btn.active {
                    color: var(--primary-teal);
                }

                .tab-btn.active::after {
                    content: '';
                    position: absolute;
                    bottom: -6px;
                    left: 0;
                    width: 100%;
                    height: 3px;
                    background: var(--primary-teal);
                    border-radius: 10px;
                }

                .tab-content {
                    display: none;
                }

                .tab-content.active {
                    display: block;
                }

                .btn-invoice {
                    background: rgba(13, 148, 136, 0.1);
                    color: var(--primary-teal);
                    padding: 6px 12px;
                    border-radius: 8px;
                    text-decoration: none;
                    font-size: 12px;
                    font-weight: 700;
                    transition: var(--transition);
                }

                .btn-invoice:hover {
                    background: var(--primary-teal);
                    color: white;
                }

                /* --- Nav Actions --- */
                .nav-actions {
                    display: flex;
                    align-items: center;
                    gap: 20px;
                }

                .noti-bell {
                    position: relative;
                    color: var(--text-secondary);
                    font-size: 20px;
                    cursor: pointer;
                    transition: var(--transition);
                    padding: 5px;
                }

                .noti-bell:hover {
                    color: var(--primary-teal);
                }

                .noti-badge {
                    position: absolute;
                    top: 0;
                    right: 0;
                    width: 10px;
                    height: 10px;
                    background: #ef4444;
                    border: 2px solid var(--white);
                    border-radius: 50%;
                }

                .noti-dropdown {
                    position: absolute;
                    top: 100%;
                    right: 0;
                    width: 300px;
                    background: var(--white);
                    border-radius: 16px;
                    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
                    border: 1px solid rgba(0, 0, 0, 0.05);
                    display: none;
                    z-index: 1001;
                    padding: 15px;
                    margin-top: 15px;
                }

                .noti-item {
                    padding: 12px;
                    border-bottom: 1px solid rgba(0, 0, 0, 0.03);
                    display: flex;
                    gap: 12px;
                    align-items: flex-start;
                }

                .noti-item:last-child {
                    border-bottom: none;
                }

                .noti-icon {
                    width: 32px;
                    height: 32px;
                    background: rgba(13, 148, 136, 0.1);
                    color: var(--primary-teal);
                    border-radius: 8px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 14px;
                    flex-shrink: 0;
                }

                .noti-text p {
                    font-size: 13px;
                    color: var(--text-main);
                    margin: 0;
                    font-weight: 600;
                    line-height: 1.4;
                }

                .noti-text span {
                    font-size: 11px;
                    color: var(--text-secondary);
                }

                /* --- Welcome Section --- */
                .welcome-flex {
                    display: flex;
                    align-items: center;
                    gap: 25px;
                    margin-bottom: 40px;
                }

                .user-avatar {
                    width: 70px;
                    height: 70px;
                    background: linear-gradient(135deg, var(--primary-teal), var(--secondary-teal));
                    border-radius: 20px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    color: white;
                    font-size: 28px;
                    font-weight: 800;
                    box-shadow: 0 10px 20px rgba(13, 148, 136, 0.2);
                }

                .welcome-text h2 {
                    font-size: 32px;
                    font-weight: 800;
                    color: var(--text-main);
                    letter-spacing: -0.5px;
                    margin-bottom: 5px;
                }

                .time-greeting {
                    color: var(--primary-teal);
                    font-weight: 700;
                    font-size: 18px;
                }
            </style>
        </head>

        <body>
            <nav>
                <a href="/" class="logo-container">
                    <div class="logo-icon"><i class="fa-solid fa-cube"></i></div>
                    <span class="logo-text">PARKWARE</span>
                </a>
                <div class="nav-links">
                        <a href="/user/dashboard" class="nav-item active"><i class="fa-solid fa-house"></i> Overview</a>
                        <a href="/user/slots" class="nav-item"><i class="fa-solid fa-square-p"></i> Book Slot</a>
                        <a href="/user/mybookings" class="nav-item"><i class="fa-solid fa-ticket"></i> My Bookings</a>
                        <a href="/user/wallet" class="nav-item"><i class="fa-solid fa-wallet"></i> Wallet History</a>
                        <a href="/user/profile" class="nav-item"><i class="fa-solid fa-user-gear"></i> Account Settings</a>
                    <div class="nav-actions">
                        <div class="noti-bell"
                            onclick="document.getElementById('notiDropdown').style.display = document.getElementById('notiDropdown').style.display === 'block' ? 'none' : 'block'">
                            <i class="fa-regular fa-bell"></i>
                            <c:if test="${unreadCount > 0}">
                                <div class="noti-badge"></div>
                            </c:if>
                             <div class="noti-dropdown" id="notiDropdown">
                                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom: 15px;">
                                    <h4 style="font-size: 14px; color: var(--text-main); margin:0;">Notifications</h4>
                                    <a href="/user/notifications" style="font-size:11px; color:var(--primary-teal); text-decoration:none;">View All</a>
                                </div>
                                <c:forEach var="n" items="${notifications}">
                                    <div class="noti-item" style="${!n.read ? 'background:#f0fdfa;' : ''}">
                                        <div class="noti-icon">
                                            <c:choose>
                                                <c:when test="${n.type eq 'EXPIRY'}"><i class="fa-solid fa-clock"></i></c:when>
                                                <c:when test="${n.type eq 'CHECKIN'}"><i class="fa-solid fa-door-open"></i></c:when>
                                                <c:when test="${n.type eq 'BALANCE'}"><i class="fa-solid fa-wallet"></i></c:when>
                                                <c:otherwise><i class="fa-solid fa-bell"></i></c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="noti-text">
                                            <p>${n.title}</p>
                                            <span>${n.message.length() > 50 ? n.message.substring(0,50).concat('...') : n.message}</span>
                                        </div>
                                    </div>
                                </c:forEach>
                                <c:if test="${empty notifications}">
                                    <p style="font-size:12px; color:var(--text-secondary); text-align:center;">No new activity</p>
                                </c:if>
                            </div>

                        </div>
                        <a href="/auth/logout" class="btn-logout">Logout</a>
                    </div>
                </div>
            </nav>

            <div class="container">
                <div class="welcome-flex">
                    <div class="user-avatar"
                        style="padding: 0; overflow: hidden; border: 3px solid var(--primary-teal); background: var(--white);">
                        <c:choose>
                            <c:when test="${not empty user.profileImage}">
                                <img src="/uploads/profile/${user.profileImage}"
                                    style="width: 100%; height: 100%; object-fit: cover;" />
                            </c:when>
                            <c:otherwise>
                                <span
                                    style="display: flex; align-items: center; justify-content: center; width: 100%; height: 100%; color: var(--primary-teal); font-weight: 800;">
                                    ${user.name.substring(0,1).toUpperCase()}
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="welcome-text">
                        <span class="time-greeting" id="timeGreeting">Good Morning,</span>
                        <h2>${user.name}!</h2>
                        <p><i class="fa-solid fa-location-dot" style="color: var(--primary-teal);"></i> ${mall != null ?
                            mall.name : 'Nexus Grand Mall, Velachery'}</p>
                    </div>
                </div>

                <c:if test="${param.success eq 'extended'}">
                    <div
                        style="background: rgba(16, 185, 129, 0.1); color: #059669; padding: 10px 20px; border-radius: 10px; margin-bottom: 30px; font-weight: 600; font-size: 14px;">
                        <i class="fa-solid fa-circle-check"></i> Booking extended successfully!
                    </div>
                </c:if>

                <div class="stats-grid">
                    <div class="stat-card">
                        <i class="fa-solid fa-calendar-check"></i>
                        <h4>Active Bookings</h4>
                        <div class="value">${activeBookings.size()}</div>
                    </div>
                    <div class="stat-card">
                        <i class="fa-solid fa-car"></i>
                        <h4>Vehicles</h4>
                        <div class="value">${vehicles.size()}</div>
                    </div>
                    <div class="stat-card">
                        <i class="fa-solid fa-clock-rotate-left"></i>
                        <h4>Total Stay</h4>
                        <div class="value">${totalStayHours} hrs</div>
                    </div>
                    <div class="stat-card">
                        <i class="fa-solid fa-wallet"></i>
                        <div style="flex-grow: 1;">
                            <h4>Wallet Balance</h4>
                            <div class="value">₹ ${user.balance != null ? user.balance : '0.00'}</div>
                        </div>
                        <div style="display: flex; gap: 10px; margin-top: 20px;">
                            <button class="btn-topup" onclick="openModal('walletModal')">+ Top Up</button>
                            <a href="/user/wallet" style="text-decoration: none; border: 1px solid var(--primary-teal); color: var(--primary-teal); padding: 12px 20px; border-radius: 12px; font-weight: 700; font-size: 14px;">Passbook</a>
                        </div>
                    </div>
                </div>

                <div class="dashboard-card">
                    <div class="dashboard-tabs">
                        <button class="tab-btn active" onclick="switchTab('active')">Ongoing & Upcoming</button>
                        <button class="tab-btn" onclick="switchTab('history')">Parking History</button>
                    </div>

                    <!-- Active Bookings Tab -->
                    <div id="active-tab" class="tab-content active">
                        <div class="card-header" style="margin-bottom: 20px;">
                            <h3 style="margin: 0; font-size: 18px;">Active Sessions</h3>
                            <a href="/user/slots" class="btn-action">Book New Slot</a>
                        </div>

                        <div class="table-responsive">
                            <c:if test="${not empty activeBookings}">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Booking Code</th>
                                            <th>Vehicle</th>
                                            <th>Slot</th>
                                            <th>Start Time</th>
                                            <th>Time Left</th>
                                            <th>Status</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="b" items="${activeBookings}">
                                            <tr>
                                                <td style="font-weight: 600; color: var(--text-main);">${b.bookingCode}
                                                </td>
                                                <td>
                                                    <div style="font-weight: 500;">${b.plateNumber}</div>
                                                    <div style="font-size: 12px; color: var(--text-secondary);">
                                                        ${b.vehicleType}</div>
                                                </td>
                                                <td><span
                                                        style="color: var(--primary-teal); font-weight: 600;">${b.slotNumber}</span>
                                                </td>
                                                <td>${b.startTime}</td>
                                                <td>
                                                    <span class="countdown-timer" data-endtime="${b.endTime}">
                                                        <i class="fa-regular fa-clock"></i> Calculating...
                                                    </span>
                                                </td>
                                                <td><span class="status-badge status-${b.status}">${b.status}</span>
                                                </td>
                                                <td>
                                                    <div style="display: flex; gap: 8px; align-items: center;">
                                                        <a href="/user/mybookings?focus=${b.slotNumber}"
                                                            style="padding: 6px 14px; font-size: 12px; border: 1px solid #7c3aed; color: #7c3aed; background: rgba(124, 58, 237, 0.05); text-decoration: none; border-radius: 8px; font-weight: 700; display: inline-flex; align-items: center; gap: 6px; transition: all 0.2s;">
                                                            <i class="fa-solid fa-location-crosshairs"></i>
                                                            <c:choose>
                                                                <c:when test="${b.vehicleType == 'BIKE'}">Find My Bike</c:when>
                                                                <c:otherwise>Find My Car</c:otherwise>
                                                            </c:choose>
                                                        </a>
                                                        <div style="position: relative; display: inline-block;">
                                                            <button
                                                                onclick="this.nextElementSibling.style.display = this.nextElementSibling.style.display === 'block' ? 'none' : 'block'"
                                                                style="background: none; border: 1px solid var(--primary-teal); color: var(--primary-teal); padding: 5px 12px; border-radius: 6px; font-size: 12px; font-weight: 700; cursor: pointer;">
                                                                Extend <i class="fa-solid fa-chevron-down"
                                                                    style="font-size: 8px;"></i>
                                                            </button>
                                                            <div
                                                                style="display: none; position: absolute; right: 0; background: white; box-shadow: 0 10px 30px rgba(0,0,0,0.1); border: 1px solid rgba(0,0,0,0.05); border-radius: 8px; z-index: 100; min-width: 120px; padding: 5px;">
                                                                <form action="/user/extendBooking" method="POST"
                                                                    style="margin: 0;">
                                                                    <input type="hidden" name="bookingId"
                                                                        value="${b.id}">
                                                                    <button name="minutes" value="30"
                                                                        style="display: block; width: 100%; text-align: left; padding: 8px 12px; background: none; border: none; font-size: 12px; cursor: pointer; color: var(--text-main); font-weight: 600; border-radius: 5px;">+
                                                                        30 Mins</button>
                                                                    <button name="minutes" value="60"
                                                                        style="display: block; width: 100%; text-align: left; padding: 8px 12px; background: none; border: none; font-size: 12px; cursor: pointer; color: var(--text-main); font-weight: 600; border-radius: 5px;">+
                                                                        1 Hour</button>
                                                                </form>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </c:if>

                            <c:if test="${empty activeBookings}">
                                <div class="empty-state">
                                    <i class="fa-solid fa-calendar-xmark"></i>
                                    <p>No ongoing bookings. Looking for a place to park?</p>
                                    <a href="/user/slots"
                                        style="color: var(--primary-teal); text-decoration: none; font-weight: 600; margin-top: 10px; display: inline-block;">Check
                                        Slot Availability</a>
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <!-- History Tab -->
                    <div id="history-tab" class="tab-content">
                        <div class="card-header" style="margin-bottom: 20px;">
                            <h3 style="margin: 0; font-size: 18px;">Past Visits</h3>
                            <span style="font-size: 13px; color: var(--text-secondary); font-weight: 600;">Last 30
                                Days</span>
                        </div>

                        <div class="table-responsive">
                            <c:if test="${not empty pastBookings}">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Date</th>
                                            <th>Vehicle</th>
                                            <th>Amount</th>
                                            <th>Status</th>
                                            <th>Invoice</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="b" items="${pastBookings}">
                                            <tr>
                                                <td style="font-weight: 600; color: var(--text-main);">
                                                    ${b.startTime.split(' ')[0]}
                                                </td>
                                                <td>
                                                    <div style="font-weight: 500;">${b.plateNumber}</div>
                                                    <div style="font-size: 11px; color: var(--text-secondary);">
                                                        ${b.vehicleType}</div>
                                                </td>
                                                <td style="font-weight: 700; color: var(--text-main);">₹ ${b.amount}
                                                </td>
                                                <td><span class="status-badge status-${b.status}"
                                                        style="font-size: 10px; padding: 4px 8px;">${b.status}</span>
                                                </td>
                                                <td>
                                                    <c:if test="${b.status eq 'COMPLETED'}">
                                                        <a href="/user/downloadInvoice/${b.id}" class="btn-invoice">
                                                            <i class="fa-solid fa-file-invoice"></i> PDF
                                                        </a>
                                                    </c:if>
                                                    <c:if test="${b.status eq 'CANCELLED'}">
                                                        <span
                                                            style="color: var(--text-secondary); font-size: 12px;">--</span>
                                                    </c:if>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </c:if>
                            <c:if test="${empty pastBookings}">
                                <div class="empty-state">
                                    <i class="fa-solid fa-clock-rotate-left"></i>
                                    <p>Your parking history is empty. Time to hit the mall!</p>
                                </div>
                            </c:if>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Wallet Top-up Modal -->
            <div id="walletModal" class="modal">
                <div class="modal-content">
                    <div class="modal-header">
                        <h2>Recharge Wallet</h2>
                        <span class="close" onclick="closeModal('walletModal')">&times;</span>
                    </div>
                    <form action="/user/addMoney" method="POST">
                        <div class="amount-grid">
                            <div class="amount-option" onclick="selectAmount(100)">₹100</div>
                            <div class="amount-option" onclick="selectAmount(200)">₹200</div>
                            <div class="amount-option" onclick="selectAmount(500)">₹500</div>
                        </div>
                        <div class="input-group">
                            <label>Or Enter Custom Amount</label>
                            <input type="number" name="amount" id="customAmount" placeholder="Min ₹10" required
                                min="10">
                        </div>
                        <button type="submit" class="btn-action"
                            style="width: 100%; padding: 16px; border-radius: 12px; font-size: 16px;">Add Money to
                            Wallet</button>
                    </form>
                </div>
            </div>
            <script>
                function updateCountdowns() {
                    document.querySelectorAll('.countdown-timer').forEach(timer => {
                        const endTimeStr = timer.getAttribute('data-endtime');
                        if (!endTimeStr || endTimeStr === '—') {
                            timer.innerText = '--:--';
                            return;
                        }

                        // Parse dd-MM-yyyy HH:mm
                        try {
                            const parts = endTimeStr.split(' ');
                            const dateParts = parts[0].split('-');
                            const timeParts = parts[1].split(':');
                            const endTime = new Date(dateParts[2], dateParts[1] - 1, dateParts[0], timeParts[0], timeParts[1]);

                            const now = new Date();
                            const diff = endTime - now;

                            if (diff <= 0) {
                                timer.innerHTML = '<span style="color: #ef4444; font-weight: 700;"><i class="fa-solid fa-circle-exclamation"></i> EXPIRED</span>';
                                return;
                            }

                            const hours = Math.floor(diff / (1000 * 60 * 60));
                            const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
                            const seconds = Math.floor((diff % (1000 * 60)) / 1000);

                            let timeLabel = "";
                            if (hours > 0) timeLabel += hours + "h ";
                            timeLabel += minutes + "m " + seconds + "s";

                            if (diff < 15 * 60 * 1000) {
                                timer.style.color = "#d97706";
                                timer.style.fontWeight = "700";
                            } else {
                                timer.style.color = "var(--primary-teal)";
                            }

                            timer.innerHTML = '<i class="fa-regular fa-clock"></i> ' + timeLabel;
                        } catch (e) {
                            timer.innerText = '--:--';
                        }
                    });
                }
                function startRazorpayPayment() {
                    const amountValue = document.getElementById('customAmount').value;
                    if (!amountValue || amountValue < 10) {
                        alert('Please enter a valid amount (Min Rs 10)');
                        return;
                    }

                    // 1. Create Order on our Backend
                    fetch('/api/payment/create-order', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify({ amount: amountValue })
                    })
                        .then(res => res.json())
                        .then(order => {
                            // Check if order is from Demo Mode
                            if (order.id.startsWith("order_DEMO")) {
                                if (confirm("DEMO MODE: Secure Razorpay keys are missing. Do you want to SIMULATE a successful payment of ₹" + amountValue + "?")) {
                                    verifyPaymentOnServer(order.id, "pay_DEMO_SUCCESS", "sig_DEMO", amountValue);
                                }
                                return;
                            }

                            // Standard Razorpay Flow
                            const options = {
                                "key": "${razorpayKeyId}",
                                "amount": order.amount,
                                "currency": "INR",
                                "name": "ParkWare Smart Parking",
                                "description": "Wallet Recharge",
                                "image": "https://cdn-icons-png.flaticon.com/512/3663/3663363.png",
                                "order_id": order.id,
                                "handler": function (response) {
                                    verifyPaymentOnServer(response.razorpay_order_id, response.razorpay_payment_id, response.razorpay_signature, amountValue);
                                },
                                "prefill": {
                                    "name": "${user.name}",
                                    "email": "${user.email}",
                                    "contact": "${user.phone}"
                                },
                                "theme": { "color": "#0d9488" }
                            };
                            const rzp = new Razorpay(options);
                            rzp.open();
                        })
                        .catch(err => {
                            console.error(err);
                            alert("Error connecting to payment gateway.");
                        });
                }

                function verifyPaymentOnServer(orderId, paymentId, signature, amount) {
                    fetch('/api/payment/verify', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify({
                            razorpay_order_id: orderId,
                            razorpay_payment_id: paymentId,
                            razorpay_signature: signature,
                            amount: amount
                        })
                    })
                        .then(res => {
                            if (res.ok) window.location.href = "/user/dashboard?success=balance_added";
                            else alert("Payment verification failed on server.");
                        });
                }
                function setGreeting() {
                    const hour = new Date().getHours();
                    const greetingEl = document.getElementById('timeGreeting');
                    if (hour < 12) greetingEl.innerText = "Good Morning,";
                    else if (hour < 17) greetingEl.innerText = "Good Afternoon,";
                    else greetingEl.innerText = "Good Evening,";
                }

                function switchTab(type) {
                    // Update buttons
                    document.querySelectorAll('.tab-btn').forEach(btn => btn.classList.remove('active'));
                    event.currentTarget.classList.add('active');

                    // Update contents
                    document.querySelectorAll('.tab-content').forEach(content => content.classList.remove('active'));
                    document.getElementById(type + '-tab').classList.add('active');
                }

                function openModal(id) {
                    document.getElementById(id).style.display = 'block';
                }

                function closeModal(id) {
                    document.getElementById(id).style.display = 'none';
                }

                function selectAmount(val) {
                    document.getElementById('customAmount').value = val;
                    document.querySelectorAll('.amount-option').forEach(opt => {
                        opt.classList.remove('selected');
                        if (opt.innerText === '₹' + val) opt.classList.add('selected');
                    });
                }

                // Close dropdown or modal if clicked outside
                window.onclick = function (event) {
                    // Close notification dropdown
                    if (!event.target.matches('.noti-bell') && !event.target.matches('.fa-bell')) {
                        const dropdown = document.getElementById('notiDropdown');
                        if (dropdown && dropdown.style.display === 'block') {
                            dropdown.style.display = 'none';
                        }
                    }
                    // Close wallet modal
                    if (event.target.className === 'modal') {
                        event.target.style.display = "none";
                    }
                }

                setGreeting();
                updateCountdowns();
                setInterval(updateCountdowns, 1000);
            </script>
        </body>

        </html>