<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Activity Inbox | Smart Park</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f8fafc; font-family: 'Plus Jakarta Sans', sans-serif; color: #1e293b; margin:0; padding:0; }
        header { background: white; padding: 20px 8%; display: flex; justify-content: space-between; align-items: center; border-bottom: 3px solid #0d9488; }
        nav a { margin-left: 20px; color: #64748b; text-decoration: none; font-weight: 600; }
        .container { padding: 40px 8%; max-width: 1000px; margin: auto; }
        .noti-item { background: white; border-radius: 12px; padding: 20px; margin-bottom: 15px; border-left: 4px solid #0d9488; display: flex; gap: 20px; align-items: center; box-shadow: 0 4px 6px rgba(0,0,0,0.02); transition: 0.2s; }
        .noti-item.unread { background: #f0fdfa; border-left-color: #0d9488; }
        .noti-item.read { opacity: 0.7; border-left-color: #cbd5e1; }
        .noti-icon { width: 45px; height: 45px; background: rgba(13, 148, 136, 0.1); color: #0d9488; border-radius: 10px; display: flex; align-items: center; justify-content: center; font-size: 20px; }
        .noti-content { flex-grow: 1; }
        .noti-title { font-weight: 800; margin-bottom: 5px; }
        .noti-msg { font-size: 14px; color: #475569; }
        .noti-meta { font-size: 12px; color: #94a3b8; margin-top: 10px; }
        .btn-read { background: none; border: 1px solid #0d9488; color: #0d9488; padding: 5px 10px; border-radius: 5px; cursor: pointer; font-size: 12px; }
    </style>
</head>
<body>
    <header>
        <h1 style="color:#0d9488;">Activity Inbox</h1>
        <nav>
            <a href="/user/dashboard">Dashboard</a>
            <a href="/user/profile">Profile</a>
            <a href="/auth/logout" style="color:#ef4444;">Logout</a>
        </nav>
    </header>
    <div class="container">
        <h2>Your Notifications</h2>
        <c:forEach var="n" items="${notifications}">
            <div class="noti-item ${n.read ? 'read' : 'unread'}" id="noti-${n.id}">
                <div class="noti-icon">
                    <c:choose>
                        <c:when test="${n.type eq 'EXPIRY'}"><i class="fa-solid fa-clock"></i></c:when>
                        <c:when test="${n.type eq 'CHECKIN'}"><i class="fa-solid fa-door-open"></i></c:when>
                        <c:when test="${n.type eq 'BALANCE'}"><i class="fa-solid fa-wallet"></i></c:when>
                        <c:otherwise><i class="fa-solid fa-bell"></i></c:otherwise>
                    </c:choose>
                </div>
                <div class="noti-content">
                    <div class="noti-title">${n.title}</div>
                    <div class="noti-msg">${n.message}</div>
                    <div class="noti-meta">
                        ${n.createdAt}
                        <c:if test="${!n.read}">
                             | <button class="btn-read" onclick="markRead('${n.id}')">Mark as Read</button>
                        </c:if>
                    </div>
                </div>
            </div>
        </c:forEach>
        <c:if test="${empty notifications}">
            <p style="text-align:center; margin-top:50px; opacity:0.5;">No activity yet.</p>
        </c:if>
    </div>
    <script>
        function markRead(id) {
            fetch('/user/notifications/read/' + id, {method: 'POST'}).then(() => {
                document.getElementById('noti-' + id).classList.remove('unread');
                document.getElementById('noti-' + id).classList.add('read');
                // Hide the button
                document.querySelector('#noti-' + id + ' .btn-read').style.display = 'none';
            });
        }
    </script>
</body>
</html>
