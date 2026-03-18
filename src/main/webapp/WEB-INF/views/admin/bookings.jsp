<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>All Bookings</title>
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

                table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 15px;
                    background-color: #1b263b;
                    border-radius: 8px;
                    overflow: hidden;
                    font-size: 14px;
                }

                th,
                td {
                    padding: 12px;
                    text-align: left;
                    border-bottom: 1px solid #415a77;
                }

                th {
                    background-color: #415a77;
                    color: white;
                }

                h2 {
                    color: #a8dadc;
                }

                .status-badge {
                    padding: 4px 8px;
                    border-radius: 4px;
                    font-weight: bold;
                    font-size: 12px;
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
                <h2>All Bookings</h2>
                <table>
                    <tr>
                        <th>Code</th>
                        <th>User</th>
                        <th>Vehicle</th>
                        <th>Slot</th>
                        <th>Check-in</th>
                        <th>Check-out</th>
                        <th>Amount</th>
                        <th>Status</th>
                    </tr>
                    <c:forEach var="b" items="${bookings}">
                        <tr>
                            <td><strong>${b.bookingCode}</strong></td>
                            <td>${b.userName}</td>
                            <td>${b.plateNumber} (${b.vehicleType})</td>
                            <td>${b.slotNumber}</td>
                            <td>${b.actualEntry != 'null' ? b.actualEntry : b.startTime}</td>
                            <td>${b.actualExit != 'null' ? b.actualExit : b.endTime}</td>
                            <td>Rs ${b.amount}</td>
                            <td><span class="status-badge ${b.status}">${b.status}</span></td>
                        </tr>
                    </c:forEach>
                </table>
            </div>
        </body>

        </html>