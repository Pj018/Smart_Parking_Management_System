<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Admin Dashboard</title>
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

                .card-row {
                    display: flex;
                    gap: 20px;
                    margin-bottom: 30px;
                }

                .stat-card {
                    background-color: #1b263b;
                    padding: 30px;
                    border-radius: 8px;
                    flex: 1;
                    text-align: center;
                    border-top: 4px solid #e63946;
                }

                .stat-card h2 {
                    margin: 0 0 10px 0;
                    color: #a8dadc;
                    font-size: 24px;
                }

                .stat-card p {
                    margin: 0;
                    font-size: 36px;
                    font-weight: bold;
                    color: white;
                }

                .stat-card.users {
                    border-top-color: #2a9d8f;
                }

                .stat-card.bookings {
                    border-top-color: #ffb703;
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                    margin-top: 15px;
                    background-color: #1b263b;
                    border-radius: 8px;
                    overflow: hidden;
                }

                th,
                td {
                    padding: 15px;
                    text-align: left;
                    border-bottom: 1px solid #415a77;
                }

                th {
                    background-color: #415a77;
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
                <div class="card-row">
                    <div class="stat-card users">
                        <h2>Total Users</h2>
                        <p>${totalUsers}</p>
                    </div>
                    <div class="stat-card bookings">
                        <h2>Total Bookings</h2>
                        <p>${totalBookings}</p>
                    </div>
                    <div class="stat-card" style="border-top-color: #ffb703;">
                        <h2>Customer Rating</h2>
                        <p style="color: #ffb703;">${averageRating} / 5</p>
                    </div>
                </div>

                <div style="background-color: #1b263b; padding: 20px; border-radius: 8px;">
                    <h2>Admin Privileges</h2>
                    <p>Welcome to the Admin Dashboard. Use the navigation links to manage users, view all bookings, and
                        monitor slot statuses across the entire mall.</p>
                </div>
            </div>
        </body>

        </html>