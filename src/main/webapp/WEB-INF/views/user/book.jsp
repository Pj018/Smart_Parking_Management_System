<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Book Slot - Smart Parking</title>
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
                    max-width: 600px;
                    margin: auto;
                    margin-top: 50px;
                }

                .card {
                    background-color: #1b263b;
                    padding: 30px;
                    border-radius: 8px;
                    border-top: 4px solid #e63946;
                }

                h2 {
                    color: #e63946;
                    margin-top: 0;
                    margin-bottom: 20px;
                }

                .form-group {
                    margin-bottom: 20px;
                }

                label {
                    display: block;
                    margin-bottom: 8px;
                    color: #a8dadc;
                    font-weight: bold;
                }

                select,
                input {
                    width: 100%;
                    padding: 10px;
                    background-color: #415a77;
                    color: white;
                    border: 1px solid #778da9;
                    border-radius: 4px;
                    box-sizing: border-box;
                }

                .info-box {
                    background-color: #0d1b2a;
                    padding: 15px;
                    border-radius: 4px;
                    margin-bottom: 20px;
                    border-left: 4px solid #2a9d8f;
                }

                .info-box p {
                    margin: 5px 0;
                }

                .btn {
                    background-color: #e63946;
                    color: white;
                    padding: 12px 20px;
                    border: none;
                    border-radius: 4px;
                    cursor: pointer;
                    width: 100%;
                    font-size: 16px;
                    font-weight: bold;
                }

                .btn:hover {
                    background-color: #d62828;
                }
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
                    <a href="/auth/logout">Logout</a>
                </nav>
            </header>

            <div class="container">
                <div class="card">
                    <h2>Book Slot: ${slot.slotNumber}</h2>

                    <div class="info-box">
                        <p><strong>Zone:</strong> ${slot.zone.name} (${slot.zone.type})</p>
                        <p><strong>Floor:</strong> Floor ${slot.zone.floor.floorNumber}</p>
                        <p><strong>Type:</strong> ${slot.type}</p>
                        <p><strong>Rate:</strong> Rs ${slot.type == 'CAR' ? '50' : '20'} / Hour</p>
                    </div>

                    <form action="/user/book" method="post">
                        <input type="hidden" name="slotId" value="${slot.id}" />

                        <div class="form-group">
                            <label>Select Vehicle</label>
                            <c:if test="${empty vehicles}">
                                <p style="color: #e63946;">You have no vehicles added! Please go to your profile to add
                                    a vehicle first.</p>
                                <a href="/user/profile" class="btn"
                                    style="text-align: center; display: block; background-color: #415a77; margin-bottom: 10px;">Go
                                    to Profile</a>
                            </c:if>
                            <c:if test="${not empty vehicles}">
                                <select name="vehicleId" required>
                                    <option value="">-- Select your vehicle --</option>
                                    <c:forEach var="v" items="${vehicles}">
                                        <c:if test="${v.type == slot.type}">
                                            <option value="${v.id}">${v.plateNumber} (${v.brand})</option>
                                        </c:if>
                                    </c:forEach>
                                </select>
                            </c:if>
                        </div>

                        <div class="form-group">
                            <label>Booking Date</label>
                            <input type="date" name="bookingDate" id="bookingDate" required />
                        </div>

                        <div class="form-group">
                            <label>Start Time</label>
                            <input type="time" name="startTime" id="startTime" required />
                        </div>

                        <div class="form-group">
                            <label>Duration</label>
                            <div style="display: flex; gap: 15px; align-items: center;">
                                <div style="flex: 1;">
                                    <small style="display: block; color: var(--text-secondary); margin-bottom: 5px;">Hours</small>
                                    <select id="durationHours" style="width: 100%;">
                                        <c:forEach var="h" begin="0" end="24">
                                            <option value="${h}" ${h == 1 ? 'selected' : ''}>${h}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div style="flex: 1;">
                                    <small style="display: block; color: var(--text-secondary); margin-bottom: 5px;">Minutes</small>
                                    <select id="durationMins" style="width: 100%;">
                                        <option value="0" selected>0</option>
                                        <option value="15">15</option>
                                        <option value="30">30</option>
                                        <option value="45">45</option>
                                    </select>
                                </div>
                            </div>
                            <input type="hidden" name="duration" id="duration" value="60" />
                            <p id="durationText" style="margin-top: 12px; font-weight: bold; color: var(--primary-teal); font-size: 14px; background: rgba(45, 212, 191, 0.1); padding: 8px 12px; border-radius: 8px; display: inline-block;">1 Hour</p>
                        </div>

                        <div class="info-box" style="background-color: #1b263b; border-left: 4px solid #f4a261;">
                            <p><strong>Your Wallet Balance:</strong> Rs <span id="userBalance">${user.balance}</span>
                            </p>
                            <p><strong>Total Estimate:</strong> Rs <span id="totalEstimate">0</span></p>
                            <p id="balanceWarning"
                                style="color: #e63946; display: none; margin-top: 10px; font-weight: bold;">
                                Insufficient balance! Please add money to your wallet.
                            </p>
                        </div>

                        <script>
                            const durationInput = document.getElementById('duration');
                             const durationHoursSelect = document.getElementById('durationHours');
                             const durationMinsSelect = document.getElementById('durationMins');
                             const totalEstimateSpan = document.getElementById('totalEstimate');
                             const userBalance = parseFloat("${user.balance}") || 0;
                             const rate = parseInt("${slot.type == 'CAR' ? 50 : 20}") || 0;
                             const confirmBtn = document.getElementById('confirmBtn');
                             const balanceWarning = document.getElementById('balanceWarning');
                             const durationText = document.getElementById('durationText');

                             function updateEstimate() {
                                 const hours = parseInt(durationHoursSelect.value) || 0;
                                 const mins = parseInt(durationMinsSelect.value) || 0;
                                 const totalMinutes = (hours * 60) + mins;
                                 
                                 // Update hidden input for form submission
                                 durationInput.value = totalMinutes;
                                 
                                 // Update human readable text
                                 if (totalMinutes > 0) {
                                     let text = "";
                                     if (hours > 0) text += hours + (hours === 1 ? " Hour" : " Hours");
                                     if (mins > 0) text += (hours > 0 ? " " : "") + mins + " Minutes";
                                     durationText.innerText = text;
                                     durationText.style.display = 'inline-block';
                                 } else {
                                     durationText.innerText = "Please select a duration";
                                     durationText.style.display = 'none';
                                 }

                                 // Calculate: (minutes / 60.0) * rate
                                 let total = (totalMinutes / 60.0) * rate;
                                 total = Math.round(total * 100) / 100; // Round to 2 decimals
                                 
                                 totalEstimateSpan.innerText = total;

                                 if (total > userBalance || totalMinutes === 0) {
                                     balanceWarning.style.display = 'block';
                                     if (totalMinutes === 0) {
                                         balanceWarning.innerText = "Duration cannot be 0!";
                                     } else {
                                         balanceWarning.innerText = "Insufficient balance! Please add money to your wallet.";
                                     }
                                     if (confirmBtn) confirmBtn.disabled = true;
                                     if (confirmBtn) confirmBtn.style.opacity = '0.5';
                                 } else {
                                     balanceWarning.style.display = 'none';
                                     if (confirmBtn) confirmBtn.disabled = false;
                                     if (confirmBtn) confirmBtn.style.opacity = '1';
                                 }
                             }

                             durationHoursSelect.addEventListener('change', updateEstimate);
                             durationMinsSelect.addEventListener('change', updateEstimate);

                            // Set default date to today
                            const today = new Date().toISOString().split('T')[0];
                            document.getElementById('bookingDate').setAttribute('min', today);
                            document.getElementById('bookingDate').value = today;

                            // Set default time to now
                            const now = new Date();
                            const currentTime = now.getHours().toString().padStart(2, '0') + ':' + now.getMinutes().toString().padStart(2, '0');
                            document.getElementById('startTime').value = currentTime;

                            updateEstimate();
                        </script>

                        <c:if test="${not empty vehicles}">
                            <button type="submit" id="confirmBtn" class="btn">Confirm Booking</button>
                        </c:if>
                    </form>
                </div>
            </div>
        </body>

        </html>