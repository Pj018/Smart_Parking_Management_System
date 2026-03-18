<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Slots - Smart Parking</title>
            <style>
                body {
                    background-color: #0d1b2a;
                    color: #e0e1dd;
                    font-family: Arial, sans-serif;
                    margin: 0;
                    padding: 0;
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
                    max-width: 1200px;
                    margin: auto;
                }

                h2 {
                    color: #a8dadc;
                    border-bottom: 1px solid #415a77;
                    padding-bottom: 10px;
                }

                .slot-grid {
                    display: flex;
                    flex-wrap: wrap;
                    gap: 15px;
                    margin-top: 20px;
                }

                .slot {
                    width: 80px;
                    height: 100px;
                    display: flex;
                    flex-direction: column;
                    justify-content: center;
                    align-items: center;
                    border-radius: 8px;
                    font-weight: bold;
                    font-size: 14px;
                    text-decoration: none;
                    transition: transform 0.2s;
                }

                .slot:hover {
                    transform: scale(1.05);
                }

                .slot.AVAILABLE {
                    background-color: #2a9d8f;
                    color: white;
                    border: 2px solid #218376;
                }

                .slot.OCCUPIED {
                    background-color: #e63946;
                    color: white;
                    border: 2px solid #b32a35;
                    cursor: not-allowed;
                }

                .slot.RESERVED {
                    background-color: #ffb703;
                    color: black;
                    border: 2px solid #cc9202;
                    cursor: not-allowed;
                }

                .slot-type {
                    font-size: 10px;
                    margin-top: 5px;
                    opacity: 0.8;
                }

                .filter-section {
                    background-color: #1b263b;
                    padding: 15px;
                    border-radius: 8px;
                    margin-bottom: 20px;
                }

                .floor-tabs {
                    display: flex;
                    gap: 10px;
                    margin-bottom: 25px;
                    border-bottom: 1px solid #415a77;
                    padding-bottom: 15px;
                    flex-wrap: wrap;
                }

                .floor-tab {
                    padding: 10px 20px;
                    background: #1b263b;
                    color: #a8dadc;
                    border-radius: 20px;
                    cursor: pointer;
                    font-weight: bold;
                    transition: 0.3s;
                    border: 1px solid #415a77;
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

                .zone-title {
                    margin-top: 30px;
                    padding-left: 10px;
                    border-left: 4px solid #e63946;
                    color: #a8dadc;
                }

                /* Favorite Heart Styles */
                .slot { position: relative; }
                .fav-heart {
                    position: absolute;
                    top: 5px;
                    right: 5px;
                    font-size: 14px;
                    color: rgba(255,255,255,0.3);
                    cursor: pointer;
                    z-index: 5;
                    transition: 0.2s;
                }
                .fav-heart.active {
                    color: #ff4757;
                    text-shadow: 0 0 5px rgba(255, 71, 87, 0.5);
                }
                .fav-heart:hover { transform: scale(1.2); color: #ff6b81; }

                .quick-book {
                    background: rgba(230, 57, 70, 0.05);
                    border: 1px dashed #e63946;
                    padding: 20px;
                    border-radius: 12px;
                    margin-bottom: 30px;
                }
                .quick-book h3 { margin: 0 0 15px 0; font-size: 16px; color: #e63946; display: flex; align-items: center; gap: 8px; }
            </style>
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        </head>

        <body>
            <header>
                <h1>Smart Parking</h1>
                <nav>
                    <a href="/user/dashboard">Dashboard</a>
                    <a href="/user/slots">Book Slot</a>
                    <a href="/user/mybookings">My Bookings</a>
                    <a href="/user/profile">Profile</a>
                    <a href="/auth/logout">Logout</a>
                </nav>
            </header>

            <div class="container">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px;">
                    <h2 style="border: none; margin: 0;">Select Parking Slot</h2>
                    <div style="display: flex; gap: 15px; font-size: 12px;">
                        <span style="display: flex; align-items: center; gap: 5px;">
                            <div style="width: 12px; height: 12px; background: #2a9d8f; border-radius: 2px;"></div>
                            Available
                        </span>
                        <span style="display: flex; align-items: center; gap: 5px;">
                            <div style="width: 12px; height: 12px; background: #e63946; border-radius: 2px;"></div>
                            Occupied
                        </span>
                        <span style="display: flex; align-items: center; gap: 5px;">
                            <div style="width: 12px; height: 12px; background: #ffb703; border-radius: 2px;"></div>
                            Reserved
                        </span>
                    </div>
                </div>

                <c:if test="${param.error != null}">
                    <div
                        style="background-color: #e63946; padding: 12px; border-radius: 8px; margin-bottom: 20px; color: white; display: flex; align-items: center; gap: 10px;">
                        <i class="fas fa-exclamation-circle"></i> Booking failed. Please try again.
                    </div>
                </c:if>

                <%-- Quick Book Favorites Section --%>
                <c:if test="${not empty favoriteSlotIds}">
                    <div class="quick-book">
                        <h3><i class="fa-solid fa-heart"></i> Your Favorite Slots (Quick Book)</h3>
                        <div class="slot-grid">
                            <c:forEach var="slot" items="${slots}">
                                <c:forEach var="favId" items="${favoriteSlotIds}">
                                    <c:if test="${slot.id == favId}">
                                        <c:choose>
                                            <c:when test="${slot.status == 'AVAILABLE'}">
                                                <a href="/user/book?slotId=${slot.id}" class="slot AVAILABLE">
                                                    <div class="fav-heart active" onclick="toggleFav(event, ${slot.id})"><i class="fa-solid fa-heart"></i></div>
                                                    <span>${slot.slotNumber}</span>
                                                    <span class="slot-type">${slot.zone.floor.name} - ${slot.zone.name}</span>
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="slot ${slot.status}">
                                                    <div class="fav-heart active" onclick="toggleFav(event, ${slot.id})"><i class="fa-solid fa-heart"></i></div>
                                                    <span>${slot.slotNumber}</span>
                                                    <span class="slot-type">${slot.status}</span>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:if>
                                </c:forEach>
                            </c:forEach>
                        </div>
                    </div>
                </c:if>

                <div class="floor-tabs">
                    <c:forEach var="floor" items="${floors}" varStatus="status">
                        <div class="floor-tab ${status.first ? 'active' : ''}" onclick="switchFloor('${floor.id}')">
                            ${floor.name}
                        </div>
                    </c:forEach>
                </div>

                <c:forEach var="floor" items="${floors}" varStatus="status">
                    <div id="floor-content-${floor.id}" class="floor-content ${status.first ? 'active' : ''}">
                        <c:forEach var="zone" items="${floor.zones}">
                            <h3 class="zone-title">Zone ${zone.name} (${zone.type})</h3>
                            <div class="slot-grid">
                                <c:forEach var="slot" items="${slots}">
                                    <c:if test="${slot.zone.id == zone.id}">
                                        <%-- Is this slot a favorite? --%>
                                        <c:set var="isFav" value="false" />
                                        <c:forEach var="favId" items="${favoriteSlotIds}">
                                            <c:if test="${slot.id == favId}">
                                                <c:set var="isFav" value="true" />
                                            </c:if>
                                        </c:forEach>

                                        <c:choose>
                                            <c:when test="${slot.status == 'AVAILABLE'}">
                                                <a href="/user/book?slotId=${slot.id}" class="slot AVAILABLE">
                                                    <div class="fav-heart ${isFav ? 'active' : ''}" onclick="toggleFav(event, ${slot.id})">
                                                        <i class="${isFav ? 'fa-solid' : 'fa-regular'} fa-heart"></i>
                                                    </div>
                                                    <span>${slot.slotNumber}</span>
                                                    <span class="slot-type">${slot.type}</span>
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <div class="slot ${slot.status}">
                                                    <div class="fav-heart ${isFav ? 'active' : ''}" onclick="toggleFav(event, ${slot.id})">
                                                        <i class="${isFav ? 'fa-solid' : 'fa-regular'} fa-heart"></i>
                                                    </div>
                                                    <span>${slot.slotNumber}</span>
                                                    <span class="slot-type">${slot.status}</span>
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

            <script>
                function switchFloor(floorId) {
                    // Update tabs
                    document.querySelectorAll('.floor-tab').forEach(tab => {
                        tab.classList.remove('active');
                    });
                    event.target.classList.add('active');

                    // Update contents
                    document.querySelectorAll('.floor-content').forEach(content => {
                        content.classList.remove('active');
                    });
                    document.getElementById('floor-content-' + floorId).classList.add('active');
                }

                async function toggleFav(event, slotId) {
                    event.stopPropagation();
                    event.preventDefault();
                    
                    const heart = event.currentTarget;
                    const icon = heart.querySelector('i');
                    
                    try {
                        const response = await fetch('/user/slots/favorite/' + slotId, {
                            method: 'POST'
                        });
                        const result = await response.text();
                        
                        if (result === 'added') {
                            heart.classList.add('active');
                            icon.classList.remove('fa-regular');
                            icon.classList.add('fa-solid');
                        } else {
                            heart.classList.remove('active');
                            icon.classList.remove('fa-solid');
                            icon.classList.add('fa-regular');
                        }
                        
                        // Optional: Refresh page to update "Quick Book" section
                        // In a real app we might just update the DOM, but refresh is simpler for now
                        // window.location.reload();
                    } catch (err) {
                        console.error("Failed to toggle favorite", err);
                    }
                }
            </script>
        </body>

        </html>