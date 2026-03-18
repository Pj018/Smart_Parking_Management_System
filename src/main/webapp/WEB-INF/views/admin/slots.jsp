<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Manage Slots</title>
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
                    display: flex;
                    align-items: center;
                    gap: 15px;
                }
                .admin-avatar {
                    width: 35px;
                    height: 35px;
                    border-radius: 50%;
                    border: 2px solid #e63946;
                    object-fit: cover;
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
                }

                .slot-grid {
                    display: flex;
                    flex-wrap: wrap;
                    gap: 10px;
                    margin-top: 20px;
                }

                .slot {
                    width: 60px;
                    height: 80px;
                    display: flex;
                    flex-direction: column;
                    justify-content: center;
                    align-items: center;
                    border-radius: 4px;
                    font-weight: bold;
                    font-size: 12px;
                }

                .slot.AVAILABLE {
                    background-color: #2a9d8f;
                    color: white;
                }

                .slot.OCCUPIED {
                    background-color: #e63946;
                    color: white;
                }

                .slot.RESERVED {
                    background-color: #ffb703;
                    color: black;
                }

                .slot-type {
                    font-size: 10px;
                    opacity: 0.8;
                }

                .zone-card {
                    background-color: #1b263b;
                    padding: 20px;
                    border-radius: 8px;
                    margin-bottom: 20px;
                }

                .btn-add {
                    background-color: #a8dadc;
                    color: #0d1b2a;
                    padding: 10px 20px;
                    border: none;
                    border-radius: 8px;
                    cursor: pointer;
                    font-weight: bold;
                    float: right;
                    margin-bottom: 20px;
                    text-decoration: none;
                }

                .btn-add:hover {
                    background-color: #457b9d;
                    color: white;
                }

                /* Modal styling */
                .modal {
                    display: none;
                    position: fixed;
                    z-index: 1000;
                    left: 0;
                    top: 0;
                    width: 100%;
                    height: 100%;
                    background-color: rgba(0, 0, 0, 0.7);
                }

                .modal-content {
                    background-color: #1b263b;
                    margin: 10% auto;
                    padding: 30px;
                    border-radius: 12px;
                    width: 400px;
                    box-shadow: 0 5px 15px rgba(0, 0, 0, 0.5);
                }

                .form-group {
                    margin-bottom: 15px;
                }

                .form-group label {
                    display: block;
                    margin-bottom: 5px;
                    font-size: 14px;
                }

                .form-group input,
                .form-group select {
                    width: 100%;
                    padding: 10px;
                    border-radius: 6px;
                    border: 1px solid #415a77;
                    background-color: #0d1b2a;
                    color: white;
                    box-sizing: border-box;
                }

                .modal-footer {
                    display: flex;
                    justify-content: flex-end;
                    gap: 10px;
                    margin-top: 20px;
                }

                .btn-save {
                    background-color: #2a9d8f;
                    color: white;
                    border: none;
                    padding: 10px 20px;
                    border-radius: 6px;
                    cursor: pointer;
                    font-weight: bold;
                }

                .btn-cancel {
                    background-color: #457b9d;
                    color: white;
                    border: none;
                    padding: 10px 20px;
                    border-radius: 6px;
                    cursor: pointer;
                }
            </style>
        </head>

        <body>
            <header>
                <h1>
                    <img src="${not empty user.profileImage ? '/uploads/profile/'.concat(user.profileImage) : 'https://ui-avatars.com/api/?name='.concat(user.name).concat('&background=e63946&color=ffffff')}" 
                         class="admin-avatar" alt="Admin">
                    Hi, ${user.name}
                </h1>
                <nav>
                    <a href="/admin/dashboard">Dashboard</a>
                    <a href="/admin/users">Manage Users</a>
                    <a href="/admin/bookings">All Bookings</a>
                    <a href="/admin/slots">Manage Slots</a>
                    <a href="/admin/reports">Reports</a>
                    <a href="/admin/reviews">Reviews</a>
                    <a href="/admin/profile">Profile</a>
                    <a href="/auth/logout">Logout</a>
                </nav>
            </header>

            <div class="container">
                <div style="overflow: hidden;">
                    <h2 style="float: left;">Manage Slots (Admin Control)</h2>
                    <button class="btn-add" onclick="document.getElementById('addSlotModal').style.display='block'">+
                        Add New Slot</button>
                </div>

                <c:if test="${param.success eq 'slot_added'}">
                    <div
                        style="background-color: rgba(42, 157, 143, 0.2); color: #2a9d8f; padding: 15px; border-radius: 8px; margin-bottom: 20px; font-weight: bold; border: 1px solid #2a9d8f;">
                        Success: New parking slot added to the system!
                    </div>
                </c:if>

                <c:if test="${param.success eq 'slot_deleted'}">
                    <div
                        style="background-color: rgba(42, 157, 143, 0.2); color: #2a9d8f; padding: 15px; border-radius: 8px; margin-bottom: 20px; font-weight: bold; border: 1px solid #2a9d8f;">
                        Success: Parking slot has been removed from the database.
                    </div>
                </c:if>

                <c:if test="${param.error eq 'deletion_failed'}">
                    <div
                        style="background-color: rgba(230, 57, 70, 0.2); color: #e63946; padding: 15px; border-radius: 8px; margin-bottom: 20px; font-weight: bold; border: 1px solid #e63946;">
                        Error: Cannot delete slot. Ensure it is AVAILABLE and has no active bookings.
                    </div>
                </c:if>

                <!-- Assuming we display all slots linearly or grouped by zone id simply for now -->
                <div class="zone-card">
                    <h3>All System Slots (Click to Manage)</h3>
                    <div class="slot-grid">
                        <c:forEach var="slot" items="${slots}">
                            <div class="slot ${slot.status}" style="cursor: pointer;"
                                onclick="openSlotModal('${slot.id}', '${slot.slotNumber}', '${slot.status}', '${slot.type}')">
                                <span>${slot.slotNumber}</span>
                                <span class="slot-type">${slot.status}</span>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Add Slot Modal -->
            <div id="addSlotModal" class="modal">
                <div class="modal-content">
                    <h3 style="color: #e63946; margin-top: 0;">Expansion: Add New Slot</h3>
                    <form action="/admin/slots/add" method="post">
                        <div class="form-group">
                            <label>Slot Number</label>
                            <input type="text" name="slotNumber" required placeholder="e.g. A21, B25">
                        </div>
                        <div class="form-group">
                            <label>Vehicle Type</label>
                            <select name="vehicleType" required>
                                <option value="CAR">Car / SUV</option>
                                <option value="BIKE">Two Wheeler</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Target Zone & Floor</label>
                            <select name="zoneId" required>
                                <c:forEach var="zone" items="${zones}">
                                    <option value="${zone.id}">${zone.floor.name} - Zone ${zone.name} (${zone.type})
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn-cancel"
                                onclick="document.getElementById('addSlotModal').style.display='none'">Cancel</button>
                            <button type="submit" class="btn-save">Save Slot</button>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Manage Slot Modal -->
            <div id="manageSlotModal" class="modal">
                <div class="modal-content">
                    <h3 id="modalSlotTitle" style="color: #a8dadc; margin-top: 0;">Slot Settings</h3>
                    <div style="margin-bottom: 20px;">
                        <p>Status: <b id="modalSlotStatus"></b></p>
                        <p>Type: <b id="modalSlotType"></b></p>
                    </div>

                    <div id="deleteSection" style="padding-top: 20px; border-top: 1px solid #415a77;">
                        <p style="color: #e63946; font-size: 13px; margin-bottom: 10px;">⚠️ Danger Zone: Removing this
                            slot is permanent.</p>
                        <form action="/admin/slots/delete" method="post" id="deleteForm">
                            <input type="hidden" name="slotId" id="deleteSlotId">
                            <button type="submit" class="btn-action btn-block"
                                style="width: 100%; padding: 12px;">Confirm Direct Removal</button>
                        </form>
                    </div>

                    <div class="modal-footer" style="margin-top: 15px;">
                        <button type="button" class="btn-cancel"
                            onclick="document.getElementById('manageSlotModal').style.display='none'">Close</button>
                    </div>
                </div>
            </div>

            <script>
                function openSlotModal(id, number, status, type) {
                    document.getElementById('modalSlotTitle').innerText = "Manage Slot: " + number;
                    document.getElementById('modalSlotStatus').innerText = status;
                    document.getElementById('modalSlotType').innerText = type;
                    document.getElementById('deleteSlotId').value = id;

                    // Only show delete option if AVAILABLE
                    if (status === 'AVAILABLE') {
                        document.getElementById('deleteSection').style.display = 'block';
                    } else {
                        document.getElementById('deleteSection').style.display = 'none';
                    }

                    document.getElementById('manageSlotModal').style.display = 'block';
                }

                window.onclick = function (event) {
                    var addModal = document.getElementById('addSlotModal');
                    var manageModal = document.getElementById('manageSlotModal');
                    if (event.target == addModal) {
                        addModal.style.display = "none";
                    }
                    if (event.target == manageModal) {
                        manageModal.style.display = "none";
                    }
                }
            </script>
        </body>

        </html>