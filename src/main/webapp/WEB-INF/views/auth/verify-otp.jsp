<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Verify OTP | Smart Parking</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;700;800&family=Plus+Jakarta+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* Base styles matching login.jsp */
        :root {
            --primary-teal: #0d9488; --secondary-teal: #0f766e; --text-main: #0f172a;
            --text-secondary: #64748b; --input-bg: #f3f4f6; --white: #ffffff;
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Plus Jakarta Sans', sans-serif; background-color: #f8fafc; min-height: 100vh; display: flex; align-items: center; justify-content: center; }
        .main-wrapper { width: 100%; min-height: 100vh; display: flex; background: var(--white); max-width: 1440px; box-shadow: 0 50px 100px -20px rgba(0, 0, 0, 0.1); }
        .login-section { flex: 1; padding: 40px 8%; display: flex; flex-direction: column; justify-content: center; background: var(--white); min-height: 100vh; }
        .logo-container { display: flex; align-items: center; gap: 10px; margin-bottom: 50px; text-decoration: none; }
        .logo-icon { width: 35px; height: 35px; background: linear-gradient(135deg, var(--text-main) 0%, #1e293b 100%); display: flex; align-items: center; justify-content: center; color: var(--white); border-radius: 8px; clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%); }
        .logo-text { font-family: 'Outfit', sans-serif; font-size: 24px; font-weight: 800; color: var(--text-main); letter-spacing: -0.5px; }
        h1 { font-family: 'Outfit', sans-serif; font-size: 42px; font-weight: 700; line-height: 1.1; color: var(--text-main); margin-bottom: 15px; max-width: 450px; }
        h1 span { color: var(--primary-teal); }
        .subtext { color: var(--text-secondary); margin-bottom: 40px; font-size: 15px; line-height: 1.6; max-width: 450px; }
        .form-container { max-width: 450px; width: 100%; }
        .input-group { margin-bottom: 24px; }
        .input-group label { display: block; font-size: 14px; font-weight: 600; color: var(--text-main); margin-bottom: 10px; }
        
        .otp-inputs { display: flex; gap: 10px; margin-bottom: 24px; }
        .otp-inputs input {
            width: 100%; height: 60px; text-align: center; border: 2px solid var(--input-bg); border-radius: 12px;
            background-color: var(--input-bg); font-family: 'Outfit', sans-serif; font-size: 24px; font-weight: 700;
            color: var(--text-main); transition: var(--transition); letter-spacing: 8px;
        }
        .otp-inputs input:focus { outline: none; border-color: var(--primary-teal); background-color: var(--white); box-shadow: 0 0 0 4px rgba(13, 148, 136, 0.1); }
        
        .btn-login { width: 100%; height: 55px; background: linear-gradient(to right, var(--primary-teal), var(--secondary-teal)); color: var(--white); border: none; border-radius: 12px; font-size: 16px; font-weight: 700; cursor: pointer; transition: var(--transition); box-shadow: 0 10px 20px rgba(13, 148, 136, 0.2); }
        .btn-login:hover { transform: translateY(-3px); box-shadow: 0 15px 30px rgba(13, 148, 136, 0.3); filter: brightness(1.1); }
        .error-msg { background-color: #fee2e2; color: #b91c1c; padding: 12px 20px; border-radius: 8px; margin-bottom: 24px; font-size: 14px; display: flex; align-items: center; gap: 10px; }
        .success-msg { background-color: #d1fae5; color: #047857; padding: 12px 20px; border-radius: 8px; margin-bottom: 24px; font-size: 14px; display: flex; align-items: center; gap: 10px; }
        .back-link { display: inline-flex; align-items: center; gap: 8px; color: var(--text-secondary); text-decoration: none; font-weight: 600; font-size: 14px; margin-top: 30px; transition: var(--transition); }
        .back-link:hover { color: var(--primary-teal); }
        
        .image-section { flex: 1.2; padding: 25px; position: relative; }
        .car-bg { width: 100%; height: 100%; background: url('/images/login-car.png') no-repeat center center; background-size: cover; border-radius: 30px; background-color: #f1f5f9; }
        
        @media (max-width: 1024px) { .image-section { display: none; } .login-section { padding: 40px; } }
        @media (max-width: 480px) { .login-section { padding: 30px 20px; } h1 { font-size: 32px; } }
    </style>
</head>

<body>
    <div class="main-wrapper">
        <section class="login-section">
            <a href="/" class="logo-container">
                <div class="logo-icon"><i class="fa-solid fa-cube"></i></div>
                <span class="logo-text">PARKWARE</span>
            </a>

            <h1>Verify <span>OTP</span></h1>
            <p class="subtext">We've sent a 6-digit one time password to <strong>${email}</strong>. Please enter the code below to verify your identity.</p>

            <div class="form-container">
                <c:if test="${not empty msg}">
                    <div class="success-msg"><i class="fa-solid fa-circle-check"></i> ${msg}</div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="error-msg"><i class="fa-solid fa-circle-exclamation"></i> ${error}</div>
                </c:if>

                <form action="/auth/verify-otp" method="post">
                    <input type="hidden" name="email" value="${email}">
                    
                    <div class="input-group">
                        <label>Enter 6-Digit Code</label>
                        <div class="otp-inputs">
                            <input type="text" name="otp" maxlength="6" placeholder="000000" autocomplete="off" required>
                        </div>
                    </div>

                    <button type="submit" class="btn-login">Verify Identity</button>
                    
                    <div style="text-align: center; margin-top: 25px; font-size: 14px; color: var(--text-secondary);">
                        Didn't receive code? 
                        <a href="/auth/forgot-password" style="color: var(--primary-teal); font-weight: 700; text-decoration: none;">Try again</a>
                    </div>
                </form>

                <a href="/auth/login" class="back-link"><i class="fa-solid fa-arrow-left"></i> Back to Login</a>
            </div>
        </section>

        <section class="image-section">
            <div class="car-bg"></div>
        </section>
    </div>
</body>
</html>
