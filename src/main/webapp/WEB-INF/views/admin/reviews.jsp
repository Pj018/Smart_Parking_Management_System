<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Reviews</title>
    <style>
        body { background-color: #0d1b2a; color: #e0e1dd; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; padding: 0; }
        header { background-color: #1b263b; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; border-bottom: 3px solid #e63946; }
        header h1 { margin: 0; color: #e63946; display: flex; align-items: center; gap: 15px; }
        .admin-avatar { width: 35px; height: 35px; border-radius: 50%; border: 2px solid #e63946; object-fit: cover; }
        nav a { color: #a8dadc; text-decoration: none; margin-left: 20px; font-weight: bold; }
        nav a:hover { color: #ffffff; }
        .container { padding: 30px; max-width: 1200px; margin: auto; }
        .avg-rating { background: rgba(230, 57, 70, 0.1); padding: 20px; border-radius: 12px; border: 1px solid #e63946; margin-bottom: 30px; display: flex; align-items: center; gap: 15px; }
        .avg-rating h2 { margin: 0; color: #ffb703; font-size: 2.5rem; }
        .review-card { background: #1b263b; border-radius: 12px; padding: 20px; margin-bottom: 20px; border-left: 5px solid #2a9d8f; position: relative; }
        .review-header { display: flex; justify-content: space-between; margin-bottom: 10px; }
        .user-info { font-weight: bold; color: #a8dadc; }
        .stars { color: #ffb703; font-size: 1.2rem; }
        .comment { font-style: italic; margin: 10px 0; line-height: 1.6; }
        .meta { font-size: 0.85rem; color: #415a77; }
        .btn-delete { background: #e63946; color: white; border: none; padding: 8px 15px; border-radius: 5px; cursor: pointer; float: right; font-weight: bold; }
        .btn-delete:hover { background: #d62d3a; }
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
        <div class="avg-rating">
            <h2><fmt:formatNumber value="${avgRating}" maxFractionDigits="1"/> / 5.0</h2>
            <div>
                <div style="font-weight: bold; color: #e63946;">Overall Customer Satisfaction</div>
                <div style="font-size: 0.9rem; opacity: 0.8;">Based on ${reviews.size()} total reviews</div>
            </div>
        </div>

        <c:if test="${param.success eq 'review_deleted'}">
            <div style="background: rgba(42, 157, 143, 0.2); color: #2a9d8f; padding: 10px; border-radius: 5px; margin-bottom: 20px; border: 1px solid #2a9d8f;">Review removed successfully.</div>
        </c:if>

        <c:forEach var="r" items="${reviews}">
            <div class="review-card">
                <form action="/admin/reviews/delete" method="post">
                    <input type="hidden" name="id" value="${r.id}">
                    <button type="submit" class="btn-delete" onclick="return confirm('Moderator: Delete this review?')">Delete</button>
                </form>
                <div class="review-header">
                    <span class="user-info">${r.user.name}</span>
                    <span class="stars">
                        <c:forEach begin="1" end="${r.rating}">★</c:forEach>
                        <c:forEach begin="${r.rating + 1}" end="5">☆</c:forEach>
                    </span>
                </div>
                <div class="comment">"${r.comment}"</div>
                <div class="meta">
                    Booking: ${r.booking.bookingCode} | 
                    Date: ${r.createdAt}
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty reviews}">
            <p style="text-align: center; opacity: 0.5; margin-top: 50px;">No reviews submitted yet.</p>
        </c:if>
    </div>
</body>
</html>
