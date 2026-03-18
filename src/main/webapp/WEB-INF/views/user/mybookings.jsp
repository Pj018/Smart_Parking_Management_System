<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>My Bookings - Smart Parking</title>
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            <script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>
            <style>
                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

                body {
                    background-color: #0d1b2a;
                    color: #e0e1dd;
                    font-family: 'Segoe UI', Arial, sans-serif;
                }

                header {
                    background-color: #1b263b;
                    padding: 15px 30px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    border-bottom: 3px solid #e63946;
                }

                header h1 {
                    margin: 0;
                    color: #e63946;
                }

                nav a {
                    color: #a8dadc;
                    text-decoration: none;
                    margin-left: 20px;
                    font-weight: bold;
                }

                nav a:hover {
                    color: #ffffff;
                }

                .container {
                    padding: 30px;
                    max-width: 1400px;
                    margin: auto;
                }

                .page-title {
                    color: #a8dadc;
                    border-bottom: 1px solid #415a77;
                    padding-bottom: 10px;
                    margin-bottom: 25px;
                    font-size: 24px;
                }

                /* ---- BOOKING CARDS ---- */
                .booking-card {
                    background-color: #1b263b;
                    border-radius: 10px;
                    margin-bottom: 15px;
                    padding: 20px;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    border-left: 5px solid #415a77;
                    transition: transform 0.2s;
                }

                .booking-card:hover {
                    transform: translateX(4px);
                }

                .card-PENDING {
                    border-left-color: #ffb703;
                }

                .card-ACTIVE {
                    border-left-color: #2a9d8f;
                }

                .card-COMPLETED {
                    border-left-color: #4CAF50;
                }

                .card-CANCELLED {
                    border-left-color: #e63946;
                }

                .booking-info h3 {
                    margin: 0 0 8px 0;
                    color: white;
                    font-size: 16px;
                }

                .booking-info p {
                    margin: 4px 0;
                    font-size: 13px;
                    color: #a8dadc;
                }

                .location-tag {
                    display: inline-flex;
                    align-items: center;
                    gap: 6px;
                    background: rgba(168, 218, 220, 0.1);
                    border: 1px solid rgba(168, 218, 220, 0.25);
                    color: #a8dadc;
                    padding: 4px 10px;
                    border-radius: 20px;
                    font-size: 12px;
                    font-weight: 600;
                    margin-top: 8px;
                }

                .status-badge {
                    padding: 6px 14px;
                    border-radius: 20px;
                    font-weight: bold;
                    font-size: 12px;
                    display: inline-block;
                }

                .status-badge.PENDING {
                    background-color: #ffb703;
                    color: black;
                }

                .status-badge.ACTIVE {
                    background-color: #2a9d8f;
                    color: white;
                }

                .status-badge.COMPLETED {
                    background-color: #4CAF50;
                    color: white;
                }

                .status-badge.CANCELLED {
                    background-color: #e63946;
                    color: white;
                }

                .btn-cancel {
                    background-color: #e63946;
                    color: white;
                    border: none;
                    padding: 8px 15px;
                    border-radius: 6px;
                    cursor: pointer;
                    font-weight: bold;
                    margin-top: 8px;
                }

                .btn-cancel:hover {
                    background-color: #d62828;
                }

                /* ---- LIVE MAP SECTION ---- */
                .map-section {
                    margin-top: 40px;
                    background-color: #1b263b;
                    border-radius: 12px;
                    padding: 25px;
                }

                .map-section h2 {
                    color: white;
                    margin-bottom: 5px;
                    font-size: 20px;
                    border: none;
                    padding: 0;
                }

                .map-section p {
                    color: #64748b;
                    font-size: 13px;
                    margin-bottom: 20px;
                }

                .map-legend {
                    display: flex;
                    gap: 15px;
                    margin-bottom: 20px;
                    flex-wrap: wrap;
                }

                .legend-item {
                    display: flex;
                    align-items: center;
                    gap: 8px;
                    font-size: 13px;
                    color: #a8dadc;
                }

                .legend-dot {
                    width: 14px;
                    height: 14px;
                    border-radius: 3px;
                }

                .floor-tabs {
                    display: flex;
                    gap: 10px;
                    margin-bottom: 20px;
                    border-bottom: 1px solid #415a77;
                    padding-bottom: 15px;
                    flex-wrap: wrap;
                }

                .floor-tab {
                    padding: 8px 18px;
                    background: #0d1b2a;
                    color: #a8dadc;
                    border-radius: 20px;
                    cursor: pointer;
                    font-weight: bold;
                    font-size: 13px;
                    border: 1px solid #415a77;
                    transition: 0.3s;
                }

                .floor-tab.active {
                    background: #e63946;
                    color: white;
                    border-color: #e63946;
                }

                .floor-content {
                    display: none;
                }

                .floor-content.active {
                    display: block;
                }

                .zone-header {
                    padding-left: 12px;
                    border-left: 4px solid #e63946;
                    margin: 20px 0 12px 0;
                    color: #a8dadc;
                    font-size: 15px;
                    font-weight: bold;
                }

                .slot-grid {
                    display: flex;
                    flex-wrap: wrap;
                    gap: 10px;
                    margin-bottom: 20px;
                }

                .slot-box {
                    width: 72px;
                    height: 80px;
                    display: flex;
                    flex-direction: column;
                    justify-content: center;
                    align-items: center;
                    border-radius: 8px;
                    font-weight: bold;
                    font-size: 13px;
                    transition: transform 0.15s;
                    position: relative;
                }

                .slot-box:hover {
                    transform: scale(1.05);
                }

                .slot-box.available {
                    background-color: #2a9d8f;
                    color: white;
                }

                .slot-box.occupied {
                    background-color: #e63946;
                    color: white;
                }

                .slot-box.reserved {
                    background-color: #ffb703;
                    color: #1b1b1b;
                }

                .slot-box.my-booking {
                    background: linear-gradient(135deg, #7c3aed, #a855f7);
                    color: white;
                    box-shadow: 0 0 16px rgba(168, 85, 247, 0.7);
                    border: 2px solid #d8b4fe;
                    animation: pulse-glow 1.8s infinite;
                }

                @keyframes pulse-glow {
                    0% {
                        box-shadow: 0 0 10px rgba(168, 85, 247, 0.5);
                    }

                    50% {
                        box-shadow: 0 0 22px rgba(168, 85, 247, 0.9);
                    }

                    100% {
                        box-shadow: 0 0 10px rgba(168, 85, 247, 0.5);
                    }
                }

                .slot-label {
                    font-size: 11px;
                    margin-top: 3px;
                    opacity: 0.85;
                }

                .my-booking-tag {
                    position: absolute;
                    top: -8px;
                    right: -8px;
                    background: #d8b4fe;
                    color: #2e0a5e;
                    border-radius: 50%;
                    width: 18px;
                    height: 18px;
                    font-size: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 900;
                }

                /* Alert banner for active booking map focus */
                .map-alert {
                    display: flex;
                    align-items: center;
                    gap: 12px;
                    background: rgba(124, 58, 237, 0.15);
                    border: 1px solid rgba(168, 85, 247, 0.4);
                    color: #c084fc;
                    padding: 12px 18px;
                    border-radius: 8px;
                    font-size: 13px;
                    font-weight: 600;
                    margin-bottom: 20px;
                }


                /* QR Modal */
                .qr-modal-overlay {
                    display: none;
                    position: fixed;
                    inset: 0;
                    background: rgba(0, 0, 0, 0.75);
                    z-index: 9999;
                    align-items: center;
                    justify-content: center;
                }

                .qr-modal-overlay.open {
                    display: flex;
                }

                .qr-modal {
                    background: #1b263b;
                    border-radius: 16px;
                    padding: 35px;
                    text-align: center;
                    max-width: 350px;
                    width: 90%;
                    border: 1px solid rgba(168, 218, 220, 0.2);
                    position: relative;
                    animation: fadeIn 0.3s ease;
                }

                .qr-modal h3 {
                    color: #a8dadc;
                    margin-bottom: 5px;
                    font-size: 18px;
                }

                .qr-modal .code-label {
                    font-size: 13px;
                    color: #64748b;
                    margin-bottom: 20px;
                    font-family: monospace;
                }

                .qr-modal .qr-box {
                    background: white;
                    padding: 15px;
                    border-radius: 10px;
                    display: inline-block;
                    margin-bottom: 20px;
                }

                .qr-modal .qr-code-text {
                    font-family: monospace;
                    font-size: 16px;
                    font-weight: 800;
                    color: #a8dadc;
                    letter-spacing: 2px;
                    background: rgba(168, 218, 220, 0.1);
                    padding: 10px 16px;
                    border-radius: 8px;
                    margin-bottom: 20px;
                }

                .qr-modal p.instructions {
                    font-size: 12px;
                    color: #64748b;
                    line-height: 1.6;
                    margin-bottom: 20px;
                }

                .qr-modal-close {
                    background: #e63946;
                    color: white;
                    border: none;
                    padding: 10px 24px;
                    border-radius: 8px;
                    cursor: pointer;
                    font-weight: bold;
                }

                .btn-show-qr {
                    background: linear-gradient(135deg, #7c3aed, #a855f7);
                    color: white;
                    border: none;
                    padding: 8px 14px;
                    border-radius: 6px;
                    cursor: pointer;
                    font-size: 12px;
                    font-weight: bold;
                    margin-top: 8px;
                    display: flex;
                    align-items: center;
                    gap: 6px;
                    transition: 0.2s;
                }

                .btn-show-qr:hover {
                    transform: translateY(-1px);
                    box-shadow: 0 4px 12px rgba(168, 85, 247, 0.4);
                }

                /* Review Styles */
                .btn-rate {
                    background-color: #ffb703;
                    color: black;
                    border: none;
                    padding: 8px 14px;
                    border-radius: 6px;
                    cursor: pointer;
                    font-size: 12px;
                    font-weight: bold;
                    margin-top: 8px;
                    display: inline-flex;
                    align-items: center;
                    gap: 6px;
                }
                .btn-rate:hover { background-color: #e5a502; }
                .reviewed-tag { color: #2a9d8f; font-size: 11px; font-weight: bold; margin-top: 10px; display: block; }
                
                .star-rating {
                    display: flex;
                    flex-direction: row-reverse;
                    justify-content: center;
                    gap: 10px;
                    margin: 20px 0;
                }
                .star-rating input { display: none; }
                .star-rating label {
                    font-size: 30px;
                    color: #415a77;
                    cursor: pointer;
                    transition: 0.2s;
                }
                .star-rating label:hover,
                .star-rating label:hover ~ label,
                .star-rating input:checked ~ label {
                    color: #ffb703;
                }

                /* --- Pathfinding Styles --- */
                .nav-overlay {
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    pointer-events: none;
                    z-index: 100;
                }
                .gate-selector {
                    display: flex;
                    gap: 15px;
                    margin: 20px 0;
                    justify-content: center;
                }
                .gate-btn {
                    background: #1b263b;
                    border: 1px solid #415a77;
                    color: #a8dadc;
                    padding: 8px 16px;
                    border-radius: 8px;
                    cursor: pointer;
                    font-size: 13px;
                    font-weight: 700;
                    transition: 0.3s;
                    display: flex;
                    align-items: center;
                    gap: 8px;
                }
                .gate-btn.active {
                    background: #7c3aed;
                    border-color: #a855f7;
                    color: white;
                    box-shadow: 0 0 15px rgba(124, 58, 237, 0.4);
                }
                .navigation-path {
                    stroke: #a855f7;
                    stroke-width: 4;
                    fill: none;
                    stroke-dasharray: 10;
                    animation: dash 1s linear infinite;
                    filter: drop-shadow(0 0 5px #7c3aed);
                }
                @keyframes dash {
                    to { stroke-dashoffset: -20; }
                }

                .path-info {
                    background: rgba(124, 58, 237, 0.1);
                    border: 1px solid rgba(124, 58, 237, 0.3);
                    padding: 12px;
                    border-radius: 8px;
                    margin-top: 15px;
                    display: none;
                    color: #d8b4fe;
                    font-size: 14px;
                    align-items: center;
                    gap: 10px;
                }


                /* --- Nav Actions --- */
                .nav-actions {
                    display: flex;
                    align-items: center;
                    gap: 20px;
                }
                nav { display: flex; align-items: center; gap: 30px; }
                header nav a { color: #a8dadc; text-decoration: none; font-weight: bold; font-size: 14px; }
                header nav a:hover { color: white; }

                .noti-bell {
                    position: relative;
                    color: #a8dadc;
                    font-size: 18px;
                    cursor: pointer;
                    transition: 0.3s;
                    padding: 5px;
                }
                .noti-bell:hover { color: white; }
                .noti-badge {
                    position: absolute;
                    top: 0;
                    right: 0;
                    width: 8px;
                    height: 8px;
                    background: #e63946;
                    border: 1px solid #1b263b;
                    border-radius: 50%;
                }
                .noti-dropdown {
                    position: absolute;
                    top: 100%;
                    right: 0;
                    width: 280px;
                    background: #1b263b;
                    border-radius: 12px;
                    box-shadow: 0 15px 30px rgba(0,0,0,0.4);
                    border: 1px solid #415a77;
                    display: none;
                    z-index: 1001;
                    padding: 15px;
                    margin-top: 10px;
                    text-align: left;
                }
                .noti-item {
                    padding: 10px 0;
                    border-bottom: 1px solid rgba(255,255,255,0.05);
                    display: flex;
                    gap: 12px;
                }
                .noti-item p { margin: 0; font-size: 13px; color: white; font-weight: bold; }
                .noti-item span { font-size: 11px; color: #a8dadc; display: block; }
                .noti-icon { color: #2a9d8f; font-size: 14px; margin-top: 3px; }
            </style>
        </head>

        <body>
            <header>
                <h1>Smart Parking</h1>
                <nav>
                    <a href="/user/dashboard">Dashboard</a>
                    <a href="/user/slots">Book Slot</a>
                    <a href="/user/mybookings">My Bookings</a>
                    <a href="/user/profile">Profile</a>
                    
                    <div class="nav-actions">
                        <div class="noti-bell" onclick="document.getElementById('notiDropdown').style.display = document.getElementById('notiDropdown').style.display === 'block' ? 'none' : 'block'">
                            <i class="fa-regular fa-bell"></i>
                            <c:if test="${unreadCount > 0}">
                                <div class="noti-badge"></div>
                            </c:if>
                            <div class="noti-dropdown" id="notiDropdown">
                                <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom: 10px;">
                                    <h4 style="font-size: 13px; color: #a8dadc; margin:0;">Activity</h4>
                                    <a href="/user/notifications" style="font-size:10px; color:#2a9d8f; text-decoration:none;">All</a>
                                </div>
                                <c:forEach var="n" items="${notifications}">
                                    <div class="noti-item">
                                        <div class="noti-icon">
                                            <c:choose>
                                                <c:when test="${n.type eq 'EXPIRY'}"><i class="fa-solid fa-clock"></i></c:when>
                                                <c:otherwise><i class="fa-solid fa-bell"></i></c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="noti-text">
                                            <p>${n.title}</p>
                                            <span>${n.message}</span>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>
                        <a href="/auth/logout" style="color:#e63946;">Logout</a>
                    </div>
                </nav>
            </header>

            <div class="container">
                <h2 class="page-title"><i class="fa-solid fa-ticket"></i> My Bookings</h2>

                <c:if test="${param.success != null}">
                    <div
                        style="background: linear-gradient(90deg,#2a9d8f,#1d7a6f); padding: 14px 18px; border-radius: 8px; margin-bottom: 20px; color: white; display:flex; align-items:center; gap:10px;">
                        <i class="fa-solid fa-circle-check"></i>
                        Booking created successfully! Note your booking code for check-in at the gate.
                    </div>
                </c:if>

                <c:if test="${empty bookings}">
                    <div class="booking-card" style="justify-content: center; text-align:center;">
                        <div>
                            <i class="fa-solid fa-calendar-xmark"
                                style="font-size:32px; color:#415a77; margin-bottom:10px;"></i>
                            <p style="color:#a8dadc;">You have no bookings yet. <a href="/user/slots"
                                    style="color:#e63946;">Book a slot now!</a></p>
                        </div>
                    </div>
                </c:if>

                <c:forEach var="b" items="${bookings}">
                    <div class="booking-card card-${b.status}">
                        <div class="booking-info">
                            <h3><i class="fa-solid fa-barcode" style="margin-right:6px;"></i>${b.bookingCode}</h3>
                            <p><strong>Vehicle:</strong> ${b.plateNumber} &nbsp;|&nbsp; <strong>Type:</strong>
                                ${b.vehicleType}</p>
                            <p><strong>Time:</strong> ${b.startTime} &rarr; ${b.endTime}</p>
                            <c:if test="${b.status == 'COMPLETED'}">
                                <p><strong>Paid:</strong> â‚¹${b.amount} via ${b.paymentMethod}</p>
                            </c:if>
                            <c:if test="${b.status == 'PENDING' || b.status == 'ACTIVE'}">
                                <p><strong>Est. Amount:</strong> â‚¹${b.amount}</p>
                            </c:if>
                            <c:if test="${not empty b.slotNumber && b.slotNumber != 'â€”'}">
                                <span class="location-tag">
                                    <i class="fa-solid fa-location-dot"></i>
                                    Slot ${b.slotNumber}
                                    &nbsp;|&nbsp; Zone ${b.zoneName}
                                    &nbsp;|&nbsp; ${b.floorName}
                                </span>
                            </c:if>
                        </div>
                        <div style="text-align: right; min-width: 140px;">
                            <div class="status-badge ${b.status}" style="margin-bottom: 12px;">${b.status}</div>
                            <c:if test="${b.status == 'PENDING' || b.status == 'ACTIVE'}">
                                <button class="btn-show-qr" onclick="showQR('${b.bookingCode}')">
                                    <i class="fa-solid fa-qrcode"></i> Show QR
                                </button>
                            </c:if>
                            <c:if test="${b.status == 'PENDING'}">
                                <form action="/user/cancelBooking" method="post" style="margin-top:6px;">
                                    <input type="hidden" name="bookingId" value="${b.id}" />
                                    <button type="submit" class="btn-cancel"
                                        onclick="return confirm('Are you sure you want to cancel this booking?');">
                                        <i class="fa-solid fa-xmark"></i> Cancel
                                    </button>
                                </form>
                            </c:if>
                            <c:if test="${b.status == 'ACTIVE' || b.status == 'PENDING'}">
                                <div style="display: flex; gap: 8px; align-items: center; justify-content: flex-end; margin-top: 8px;">
                                    <a href="/user/mybookings?focus=${b.slotNumber}"
                                        style="padding: 6px 14px; font-size: 12px; border: 1px solid #7c3aed; color: #7c3aed; background: rgba(124, 58, 237, 0.05); text-decoration: none; border-radius: 8px; font-weight: 700; display: inline-flex; align-items: center; gap: 6px; transition: all 0.2s;">
                                        <i class="fa-solid fa-location-crosshairs"></i>
                                        <c:choose>
                                            <c:when test="${b.vehicleType == 'BIKE'}">Find My Bike</c:when>
                                            <c:otherwise>Find My Car</c:otherwise>
                                        </c:choose>
                                    </a>
                                </div>
                            </c:if>
                            <c:if test="${b.status == 'COMPLETED'}">
                                <c:choose>
                                    <c:when test="${!b.reviewed}">
                                        <button class="btn-rate" onclick="openReviewModal('${b.id}', '${b.bookingCode}')">
                                            <i class="fa-solid fa-star"></i> Rate Experience
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="reviewed-tag"><i class="fa-solid fa-check"></i> Reviewed</span>
                                    </c:otherwise>
                                </c:choose>
                            </c:if>
                        </div>
                    </div>
                </c:forEach>

                <!-- LIVE MAP SECTION -->
                <div class="map-section">
                    <h2><i class="fa-solid fa-map" style="margin-right:8px; color:#a855f7;"></i>Live Parking Map</h2>
                    <p>Your active booked slot is highlighted in purple. Click a floor tab to switch levels.</p>

                    <c:if test="${not empty myActiveSlots}">
                        <div class="map-alert">
                            <i class="fa-solid fa-location-crosshairs" style="font-size:18px;"></i>
                            Your booked slot is shown in <strong style="color:#d8b4fe;">purple</strong>. Select an entry gate below to see the path.
                        </div>

                        <div class="gate-selector">
                            <button class="gate-btn" onclick="startNavigation(this, 'Gate 1')"><i class="fa-solid fa-door-open"></i> Entry Gate 1</button>
                            <button class="gate-btn" onclick="startNavigation(this, 'Gate 2')"><i class="fa-solid fa-door-open"></i> Entry Gate 2</button>
                            <button class="gate-btn" onclick="startNavigation(this, 'Gate 3')"><i class="fa-solid fa-door-open"></i> Entry Gate 3</button>
                        </div>
                    </c:if>

                    <div id="path-instruction" class="path-info">
                        <i class="fa-solid fa-route"></i>
                        <span id="instruction-text"></span>
                    </div>

                    <div class="map-legend">
                        <div class="legend-item">
                            <div class="legend-dot" style="background:#2a9d8f;"></div> Available
                        </div>
                        <div class="legend-item">
                            <div class="legend-dot" style="background:#e63946;"></div> Occupied
                        </div>
                        <div class="legend-item">
                            <div class="legend-dot" style="background:#ffb703;"></div> Reserved
                        </div>
                        <div class="legend-item">
                            <div class="legend-dot"
                                style="background:linear-gradient(135deg,#7c3aed,#a855f7); box-shadow:0 0 8px rgba(168,85,247,0.7);">
                            </div> Your Booking
                        </div>
                    </div>

                    <div class="floor-tabs">
                        <c:forEach var="floor" items="${floors}" varStatus="fStatus">
                            <div class="floor-tab ${fStatus.first ? 'active' : ''}"
                                onclick="switchFloor('${floor.id}')">
                                <i class="fa-solid fa-layer-group" style="margin-right:5px;"></i>${floor.name}
                            </div>
                        </c:forEach>
                    </div>

                    <c:forEach var="floor" items="${floors}" varStatus="fStatus">
                        <div id="floor-content-${floor.id}" class="floor-content ${fStatus.first ? 'active' : ''}" style="position:relative;">
                            <%-- Path Canvas Overlay --%>
                            <svg class="nav-overlay" id="path-svg-${floor.id}"></svg>
                            
                            <%-- Gates Visualization at floor start/end --%>
                            <div class="gate-marker" id="gate-Marker-Gate 1-${floor.id}" style="text-align:center; padding: 10px; color:#415a77; font-size:11px; font-weight:800; border: 1px dashed #415a77; margin-bottom:20px; border-radius:10px;">
                                <i class="fa-solid fa-arrow-down"></i> ENTRY GATE 1 & 2
                            </div>

                            <c:forEach var="zone" items="${floor.zones}">
                                <div class="zone-header">Zone ${zone.name} &nbsp;(${zone.type})</div>
                                <div class="slot-grid">
                                    <c:forEach var="slot" items="${slots}">
                                        <c:if test="${slot.zone.id == zone.id}">
                                            <%-- Check if this slot is the user's active booking --%>
                                                <c:set var="isMySlot" value="false" />
                                                <c:forEach var="mySlot" items="${myActiveSlots}">
                                                    <c:if test="${slot.slotNumber == mySlot}">
                                                        <c:set var="isMySlot" value="true" />
                                                    </c:if>
                                                </c:forEach>

                                                <c:choose>
                                                    <c:when test="${isMySlot}">
                                                        <div class="slot-box my-booking">
                                                            <div class="my-booking-tag"><i class="fa-solid fa-star"
                                                                    style="font-size:8px;"></i></div>
                                                            <span>${slot.slotNumber}</span>
                                                            <span class="slot-label">YOURS</span>
                                                        </div>
                                                    </c:when>
                                                    <c:when test="${slot.status == 'AVAILABLE'}">
                                                        <div class="slot-box available">
                                                            <span>${slot.slotNumber}</span>
                                                            <span class="slot-label">${slot.type}</span>
                                                        </div>
                                                    </c:when>
                                                    <c:when test="${slot.status == 'RESERVED'}">
                                                        <div class="slot-box reserved">
                                                            <span>${slot.slotNumber}</span>
                                                            <span class="slot-label">RESERVED</span>
                                                        </div>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <div class="slot-box occupied">
                                                            <span>${slot.slotNumber}</span>
                                                            <span class="slot-label">OCCUPIED</span>
                                                        </div>
                                                    </c:otherwise>
                                                </c:choose>
                                        </c:if>
                                    </c:forEach>
                                </div>
                            </c:forEach>
                        </div>
                    </c:forEach>
                </div>

            </div>


            <!-- QR CODE MODAL -->
            <div class="qr-modal-overlay" id="qrModalOverlay" onclick="closeQR(event)">
                <div class="qr-modal">
                    <h3><i class="fa-solid fa-qrcode" style="margin-right:8px; color:#a855f7;"></i>Show at Gate</h3>
                    <div id="qrBookingCodeDisplay" class="code-label">Booking Code</div>
                    <div class="qr-box">
                        <div id="qrCodeContainer"></div>
                    </div>
                    <div id="qrCodeTextDisplay" class="qr-code-text"></div>
                    <p class="instructions">Show this QR code to the gate operator.<br>The gate will open and directions
                        to your slot will be displayed.</p>
                    <button class="qr-modal-close"
                        onclick="document.getElementById('qrModalOverlay').classList.remove('open')"><i
                            class="fa-solid fa-xmark"></i> Close</button>
                </div>
            </div>
            <script>
                function switchFloor(floorId) {
                    document.querySelectorAll('.floor-tab').forEach(tab => tab.classList.remove('active'));
                    event.currentTarget.classList.add('active');
                    document.querySelectorAll('.floor-content').forEach(c => c.classList.remove('active'));
                    document.getElementById('floor-content-' + floorId).classList.add('active');
                    
                    // Clear existing paths when switching floors
                    clearNavigation();
                }

                function clearNavigation() {
                    document.querySelectorAll('.nav-overlay').forEach(svg => svg.innerHTML = '');
                    document.querySelectorAll('.gate-btn').forEach(btn => btn.classList.remove('active'));
                    document.getElementById('path-instruction').style.display = 'none';
                }

                function startNavigation(btn, gateName) {
                    clearNavigation();
                    btn.classList.add('active');

                    const activeFloorContent = document.querySelector('.floor-content.active');
                    const floorId = activeFloorContent.id.split('-').pop();
                    const svg = document.getElementById('path-svg-' + floorId);
                    const mySlot = activeFloorContent.querySelector('.slot-box.my-booking');

                    if (!mySlot) {
                        document.getElementById('path-instruction').style.display = 'flex';
                        document.getElementById('instruction-text').innerText = "Your booked slot is on a different floor. Please switch floors to see the path.";
                        return;
                    }

                    // Define Gate Point (relative to activeFloorContent)
                    const gateMarker = document.getElementById('gate-Marker-Gate 1-' + floorId);
                    const containerRect = activeFloorContent.getBoundingClientRect();
                    const gateRect = gateMarker.getBoundingClientRect();
                    const slotRect = mySlot.getBoundingClientRect();

                    const startX = (gateRect.left + gateRect.width / 2) - containerRect.left;
                    const startY = (gateRect.bottom) - containerRect.top;

                    const endX = (slotRect.left + slotRect.width / 2) - containerRect.left;
                    const endY = (slotRect.top + slotRect.height / 2) - containerRect.top;

                    // Draw the Path (Simple 2-segment path: Vertical then Horizontal or vice-versa)
                    // In a real grid, this would be a multi-node path.
                    // Here we assume an aisle-based approach.
                    
                    const midY = startY + (endY - startY) / 2;

                    const pathData = `M ${startX} ${startY} L ${startX} ${midY} L ${endX} ${midY} L ${endX} ${endY}`;
                    
                    const path = document.createElementNS("http://www.w3.org/2000/svg", "path");
                    path.setAttribute("d", pathData);
                    path.setAttribute("class", "navigation-path");
                    
                    svg.appendChild(path);

                    // Add an arrow at the end
                    const arrow = document.createElementNS("http://www.w3.org/2000/svg", "circle");
                    arrow.setAttribute("cx", endX);
                    arrow.setAttribute("cy", endY);
                    arrow.setAttribute("r", 5);
                    arrow.setAttribute("fill", "#a855f7");
                    svg.appendChild(arrow);

                    document.getElementById('path-instruction').style.display = 'flex';
                    document.getElementById('instruction-text').innerText = "Follow the glowing path from " + gateName + " to your slot.";
                }

                // Auto-scroll to user's booked slot if on this page
                window.addEventListener('load', function () {
                    const urlParams = new URLSearchParams(window.location.search);
                    const focusSlot = urlParams.get('focus');

                    let targetSlot;
                    if (focusSlot) {
                        // Find the specific slot box that matches the number
                        document.querySelectorAll('.slot-box.my-booking').forEach(box => {
                            if (box.textContent.includes(focusSlot)) {
                                targetSlot = box;
                            }
                        });
                    }

                    // Fallback to the first my-booking slot if no specific focus or not found
                    if (!targetSlot) {
                        targetSlot = document.querySelector('.slot-box.my-booking');
                    }

                    if (targetSlot) {
                        // Find which floor section it belongs to and activate it
                        const floorContent = targetSlot.closest('.floor-content');
                        if (floorContent) {
                            const floorId = floorContent.id.replace('floor-content-', '');
                            // Activate the correct tab
                            document.querySelectorAll('.floor-tab').forEach(tab => tab.classList.remove('active'));
                            document.querySelectorAll('.floor-content').forEach(c => c.classList.remove('active'));

                            const tab = document.querySelector(`[onclick="switchFloor('${floorId}')"]`);
                            if (tab) tab.classList.add('active');
                            floorContent.classList.add('active');

                            // Scroll to the slot with a slight delay for the tab transition
                            setTimeout(() => {
                                targetSlot.scrollIntoView({ behavior: 'smooth', block: 'center' });
                                // Add a temporary ultra-glow to the focused one
                                targetSlot.style.boxShadow = '0 0 30px #7c3aed, 0 0 60px #7c3aed';
                                setTimeout(() => {
                                    targetSlot.style.boxShadow = '';
                                }, 3000);
                            }, 500);
                        }
                    }
                });
                function showQR(bookingCode) {
                    var container = document.getElementById('qrCodeContainer');
                    container.innerHTML = '';
                    new QRCode(container, { text: bookingCode, width: 180, height: 180, colorDark: '#0d1b2a', colorLight: '#ffffff', correctLevel: QRCode.CorrectLevel.H });
                    document.getElementById('qrCodeTextDisplay').textContent = bookingCode;
                    document.getElementById('qrModalOverlay').classList.add('open');
                }
                function closeQR(event) {
                    if (event.target.id === 'qrModalOverlay') document.getElementById('qrModalOverlay').classList.remove('open');
                }

                function openReviewModal(id, code) {
                    document.getElementById('reviewBookingId').value = id;
                    document.getElementById('reviewBookingCode').innerText = code;
                    document.getElementById('reviewModalOverlay').classList.add('open');
                }
                function closeReview(event) {
                    if (event.target.id === 'reviewModalOverlay') document.getElementById('reviewModalOverlay').classList.remove('open');
                }
            </script>

            <!-- REVIEW MODAL -->
            <div class="qr-modal-overlay" id="reviewModalOverlay" onclick="closeReview(event)">
                <div class="qr-modal" style="max-width: 400px;">
                    <h3><i class="fa-solid fa-comment-dots" style="margin-right:8px; color:#ffb703;"></i>Rate Your Stay</h3>
                    <p class="instructions">How was your experience with booking <span id="reviewBookingCode" style="color:white; font-weight:bold;"></span>?</p>
                    
                    <form action="/reviews/submit" method="post">
                        <input type="hidden" name="bookingId" id="reviewBookingId">
                        
                        <div class="star-rating">
                            <input type="radio" id="star5" name="rating" value="5" required/><label for="star5" title="5 stars">★</label>
                            <input type="radio" id="star4" name="rating" value="4"/><label for="star4" title="4 stars">★</label>
                            <input type="radio" id="star3" name="rating" value="3"/><label for="star3" title="3 stars">★</label>
                            <input type="radio" id="star2" name="rating" value="2"/><label for="star2" title="2 stars">★</label>
                            <input type="radio" id="star1" name="rating" value="1"/><label for="star1" title="1 star">★</label>
                        </div>
                        
                        <textarea name="comment" placeholder="Tell us more about the facilities, lighting, or staff..." 
                                  style="width:100%; height:100px; background:#0d1b2a; color:white; border:1px solid #415a77; border-radius:8px; padding:10px; margin-bottom:20px; font-family:inherit;"></textarea>
                        
                        <div style="display:flex; gap:10px; justify-content:center;">
                            <button type="button" class="qr-modal-close" style="background:#415a77;" onclick="document.getElementById('reviewModalOverlay').classList.remove('open')">Cancel</button>
                            <button type="submit" class="qr-modal-close" style="background:#2a9d8f;">Submit Review</button>
                        </div>
                    </form>
                </div>
            </div>
        </body>

        </html>