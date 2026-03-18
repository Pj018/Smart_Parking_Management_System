<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Profile | Parkware</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@500;600;700;800&family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-red: #e63946;
            --secondary-dark: #1b263b;
            --bg-dark: #0d1b2a;
            --text-main: #f8fafc;
            --text-secondary: #94a3b8;
            --bg-card: rgba(27, 38, 59, 0.6);
            --white: #ffffff;
            --transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            --red-glow: 0 0 20px rgba(230, 57, 70, 0.4);
            --border-glow: 1px solid rgba(230, 57, 70, 0.2);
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
            overflow-x: hidden;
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
            background: linear-gradient(135deg, var(--primary-red) 0%, #9a2b34 100%);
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
            color: var(--primary-red);
        }

        .container {
            padding: 60px 8%;
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 350px 1fr;
            gap: 40px;
        }

        @media (max-width: 992px) {
            .container {
                grid-template-columns: 1fr;
            }
        }

        .profile-side {
            display: flex;
            flex-direction: column;
            gap: 30px;
        }

        .glass-card {
            background: var(--bg-card);
            backdrop-filter: blur(20px);
            border: var(--border-glow);
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }

        .profile-header {
            text-align: center;
            margin-bottom: 20px;
        }

        .avatar-wrap {
            position: relative;
            width: 150px;
            height: 150px;
            margin: 0 auto 20px;
        }

        .profile-img {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid var(--primary-red);
            box-shadow: var(--red-glow);
        }

        .upload-btn-label {
            position: absolute;
            bottom: 5px;
            right: 5px;
            width: 40px;
            height: 40px;
            background: var(--primary-red);
            color: var(--white);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 4px 10px rgba(0,0,0,0.3);
        }

        .upload-btn-label:hover {
            transform: scale(1.1);
            background: var(--white);
            color: var(--primary-red);
        }

        .profile-name {
            font-family: 'Outfit', sans-serif;
            font-size: 24px;
            margin-bottom: 5px;
        }

        .profile-role {
            color: var(--primary-red);
            font-weight: 700;
            text-transform: uppercase;
            font-size: 12px;
            letter-spacing: 2px;
        }

        .info-main {
            display: flex;
            flex-direction: column;
            gap: 30px;
        }

        .section-title {
            font-family: 'Outfit', sans-serif;
            font-size: 20px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title i {
            color: var(--primary-red);
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .input-group {
            margin-bottom: 20px;
        }

        .input-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: var(--text-secondary);
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .cyber-input {
            width: 100%;
            background: rgba(255, 255, 255, 0.03);
            border: 1px solid rgba(255, 255, 255, 0.1);
            padding: 14px 18px;
            border-radius: 12px;
            color: var(--white);
            font-family: inherit;
            transition: var(--transition);
        }

        .cyber-input:focus {
            outline: none;
            border-color: var(--primary-red);
            background: rgba(230, 57, 70, 0.05);
            box-shadow: 0 0 15px rgba(230, 57, 70, 0.1);
        }

        .cyber-input:disabled {
            opacity: 0.5;
            cursor: not-allowed;
            background: rgba(0,0,0,0.2);
        }

        .btn-update {
            background: linear-gradient(135deg, var(--primary-red) 0%, #9a2b34 100%);
            color: var(--white);
            border: none;
            padding: 15px 30px;
            border-radius: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 1px;
            cursor: pointer;
            transition: var(--transition);
            width: fit-content;
        }

        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: var(--red-glow);
        }

        .alert {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 600;
            font-size: 14px;
        }

        .alert-success {
            background: rgba(16, 185, 129, 0.1);
            color: #10b981;
            border: 1px solid rgba(16, 185, 129, 0.2);
        }

        .alert-error {
            background: rgba(244, 63, 94, 0.1);
            color: #f43f5e;
            border: 1px solid rgba(244, 63, 94, 0.2);
        }
    </style>
</head>
<body>
    <nav>
        <a href="/admin/dashboard" class="logo-container">
            <div class="logo-icon"><i class="fa-solid fa-crown"></i></div>
            <div class="logo-text">SMART PARKING</div>
        </a>
        <div class="nav-links">
            <a href="/admin/dashboard">Dashboard</a>
            <a href="/admin/users">Manage Users</a>
            <a href="/admin/bookings">All Bookings</a>
            <a href="/admin/slots">Manage Slots</a>
            <a href="/admin/reports">Reports</a>
            <a href="/admin/reviews">Reviews</a>
            <a href="/admin/profile" class="active">Profile</a>
            <a href="/auth/logout" style="color: #f43f5e;"><i class="fa-solid fa-power-off"></i> Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="profile-side">
            <div class="glass-card">
                <div class="profile-header">
                    <div class="avatar-wrap">
                        <img id="profilePreview" 
                             src="${not empty user.profileImage ? '/uploads/profile/'.concat(user.profileImage) : 'https://ui-avatars.com/api/?name='.concat(user.name).concat('&background=e63946&color=ffffff&size=200')}" 
                             class="profile-img" alt="Profile">
                        
                        <form id="photoForm" action="/admin/uploadProfilePhoto" method="post" enctype="multipart/form-data">
                            <label for="photoUpload" class="upload-btn-label">
                                <i class="fa-solid fa-camera"></i>
                            </label>
                            <input type="file" id="photoUpload" name="photo" accept="image/*" style="display: none;" onchange="submitPhoto()"/>
                        </form>
                    </div>
                    <h2 class="profile-name">${user.name}</h2>
                    <div class="profile-role">System Administrator</div>
                </div>
            </div>

            <div class="glass-card" style="padding: 30px;">
                <h3 class="section-title"><i class="fa-solid fa-shield-halved"></i> Admin Access</h3>
                <div class="input-group">
                    <label>Admin ID</label>
                    <div class="cyber-input" style="background: rgba(0,0,0,0.1);">SYS-ADM-${user.id}00${user.id}</div>
                </div>
                <div class="input-group">
                    <label>Clearance Level</label>
                    <div class="cyber-input" style="background: rgba(0,0,0,0.1); color: var(--primary-red); font-weight: 800;">ROOT ACCESS</div>
                </div>
            </div>
        </div>

        <div class="info-main">
            <div class="glass-card">
                <h3 class="section-title"><i class="fa-solid fa-user-gear"></i> Admin Settings</h3>
                
                <c:if test="${param.success == 'profile'}">
                    <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> Admin profile updated successfully!</div>
                </c:if>
                <c:if test="${param.success == 'photo_updated'}">
                    <div class="alert alert-success"><i class="fa-solid fa-camera"></i> Admin avatar synchronized.</div>
                </c:if>

                <form action="/admin/profile/update" method="post">
                    <div class="form-grid">
                        <div class="input-group">
                            <label>Admin Name</label>
                            <input type="text" name="name" value="${user.name}" class="cyber-input" required>
                        </div>
                        <div class="input-group">
                            <label>Official Phone</label>
                            <input type="text" name="phone" value="${user.phone}" class="cyber-input" required>
                        </div>
                    </div>
                    <div class="input-group">
                        <label>Login Email (Restricted)</label>
                        <input type="email" value="${user.email}" class="cyber-input" disabled>
                        <small style="color: var(--text-secondary); font-size: 11px; display: block; margin-top: 5px;">Email changes require database-level authorization.</small>
                    </div>
                    <button type="submit" class="btn-update">Update Admin Record</button>
                </form>
            </div>

            <div class="glass-card">
                <h3 class="section-title"><i class="fa-solid fa-key"></i> Security Credentials</h3>
                
                <c:if test="${param.success == 'password'}">
                    <div class="alert alert-success"><i class="fa-solid fa-circle-check"></i> Admin password updated.</div>
                </c:if>
                <c:if test="${param.error == 'password'}">
                    <div class="alert alert-error"><i class="fa-solid fa-triangle-exclamation"></i> Old password verification failed.</div>
                </c:if>

                <form action="/admin/profile/password" method="post">
                    <div class="form-grid">
                        <div class="input-group">
                            <label>Old Password</label>
                            <input type="password" name="oldPassword" class="cyber-input" required>
                        </div>
                        <div class="input-group">
                            <label>New Master Password</label>
                            <input type="password" name="newPassword" class="cyber-input" required>
                        </div>
                    </div>
                    <button type="submit" class="btn-update" style="background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1);">Change Credentials</button>
                </form>
            </div>
        </div>
    </div>

    <script>
        function submitPhoto() {
            const fileInput = document.getElementById('photoUpload');
            if (fileInput.files && fileInput.files[0]) {
                document.getElementById('photoForm').submit();
            }
        }
    </script>
</body>
</html>
