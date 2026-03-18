<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password | Smart Parking</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;700;800&family=Plus+Jakarta+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --primary-teal: #0d9488;
            --secondary-teal: #0f766e;
            --text-main: #0f172a;
            --text-secondary: #64748b;
            --input-bg: #f3f4f6;
            --white: #ffffff;
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: #f8fafc;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow-x: hidden;
        }

        .main-wrapper {
            width: 100%;
            min-height: 100vh;
            display: flex;
            background: var(--white);
            max-width: 1440px;
            box-shadow: 0 50px 100px -20px rgba(0, 0, 0, 0.1);
        }

        .login-section {
            flex: 1;
            padding: 40px 8%;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: var(--white);
            overflow-y: auto;
            min-height: 100vh;
        }

        .logo-container {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 50px;
            text-decoration: none;
        }

        .logo-icon {
            width: 35px;
            height: 35px;
            background: linear-gradient(135deg, var(--text-main) 0%, #1e293b 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--white);
            border-radius: 8px;
            clip-path: polygon(50% 0%, 100% 25%, 100% 75%, 50% 100%, 0% 75%, 0% 25%);
        }

        .logo-text {
            font-family: 'Outfit', sans-serif;
            font-size: 24px;
            font-weight: 800;
            color: var(--text-main);
            letter-spacing: -0.5px;
        }

        h1 {
            font-family: 'Outfit', sans-serif;
            font-size: 42px;
            font-weight: 700;
            line-height: 1.1;
            color: var(--text-main);
            margin-bottom: 20px;
            max-width: 450px;
        }

        h1 span { color: var(--primary-teal); }
        
        .subtext {
            color: var(--text-secondary);
            margin-bottom: 40px;
            font-size: 15px;
            line-height: 1.6;
            max-width: 450px;
        }

        .form-container { max-width: 450px; width: 100%; }

        .input-group { margin-bottom: 24px; }
        .input-group label {
            display: block; font-size: 14px; font-weight: 600; color: var(--text-main); margin-bottom: 10px;
        }
        .input-group input {
            width: 100%; height: 55px; padding: 0 20px; border: none; border-radius: 12px;
            background-color: var(--input-bg); font-family: inherit; font-size: 15px;
            color: var(--text-main); transition: var(--transition);
        }
        .input-group input:focus {
            outline: none; background-color: #e5e7eb; box-shadow: 0 0 0 2px rgba(13, 148, 136, 0.2);
        }

        .btn-login {
            width: 100%;
            height: 55px;
            background: linear-gradient(to right, var(--primary-teal), var(--secondary-teal));
            color: var(--white);
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 10px 20px rgba(13, 148, 136, 0.2);
        }
        .btn-login:hover {
            transform: translateY(-3px); box-shadow: 0 15px 30px rgba(13, 148, 136, 0.3); filter: brightness(1.1);
        }

        .error-msg {
            background-color: #fee2e2; color: #b91c1c; padding: 12px 20px; border-radius: 8px;
            margin-bottom: 24px; font-size: 14px; display: flex; align-items: center; gap: 10px;
        }

        .back-link {
            display: inline-flex; align-items: center; gap: 8px; color: var(--text-secondary);
            text-decoration: none; font-weight: 600; font-size: 14px; margin-top: 30px; transition: var(--transition);
        }
        .back-link:hover { color: var(--primary-teal); }

        .image-section { flex: 1.2; padding: 25px; position: relative; }
        .car-bg {
            width: 100%; height: 100%; background: url('/images/login-car.png') no-repeat center center;
            background-size: cover; border-radius: 30px; background-color: #f1f5f9;
        }

        @media (max-width: 1024px) {
            .image-section { display: none; }
            .login-section { padding: 40px; }
        }
        @media (max-width: 480px) {
            .login-section { padding: 30px 20px; }
            h1 { font-size: 32px; }
            .logo-container { top: 30px; }
        }
    </style>
</head>

<body>
    <div class="main-wrapper">
        <section class="login-section">
            <a href="/" class="logo-container">
                <div class="logo-icon"><i class="fa-solid fa-cube"></i></div>
                <span class="logo-text">PARKWARE</span>
            </a>

            <h1>Forgot your <span>Password?</span></h1>
            <p class="subtext">Enter the email address associated with your account and we'll send you an OTP to reset your password.</p>

            <div class="form-container">
                <c:if test="${not empty error}">
                    <div class="error-msg"><i class="fa-solid fa-circle-exclamation"></i> ${error}</div>
                </c:if>

                <form action="/auth/forgot-password" method="post">
                    <div class="input-group">
                        <label>Registered Email Address</label>
                        <input type="email" name="email" placeholder="example@gmail.com" required>
                    </div>

                    <button type="submit" class="btn-login">Send Reset Code <i class="fa-solid fa-arrow-right" style="margin-left: 8px;"></i></button>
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
