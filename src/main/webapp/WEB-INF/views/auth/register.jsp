<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Register | Smart Parking</title>
            <!-- Google Fonts -->
            <link
                href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;600;700;800&family=Plus+Jakarta+Sans:wght@300;400;500;600&display=swap"
                rel="stylesheet">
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

                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                }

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

                /* --- Left Section (Form) --- */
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
                    margin-bottom: 30px;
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
                    font-size: 48px;
                    font-weight: 700;
                    line-height: 1.1;
                    color: var(--text-main);
                    margin-bottom: 30px;
                    max-width: 450px;
                }

                h1 span {
                    color: var(--primary-teal);
                }

                .form-container {
                    max-width: 450px;
                    width: 100%;
                }

                .input-grid {
                    display: grid;
                    grid-template-columns: 1fr;
                    gap: 18px;
                }

                .input-group label {
                    display: block;
                    font-size: 13px;
                    font-weight: 600;
                    color: var(--text-main);
                    margin-bottom: 8px;
                }

                .input-group input {
                    width: 100%;
                    height: 50px;
                    padding: 0 20px;
                    border: none;
                    border-radius: 12px;
                    background-color: var(--input-bg);
                    font-family: inherit;
                    font-size: 14px;
                    color: var(--text-main);
                    transition: var(--transition);
                }

                .input-group input:focus {
                    outline: none;
                    background-color: #e5e7eb;
                    box-shadow: 0 0 0 2px rgba(13, 148, 136, 0.2);
                }

                .btn-register {
                    width: 220px;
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
                    margin-top: 10px;
                }

                .btn-register:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 15px 30px rgba(13, 148, 136, 0.3);
                    filter: brightness(1.1);
                }

                .login-link {
                    margin-top: 25px;
                    font-size: 14px;
                    color: var(--text-secondary);
                }

                .login-link a {
                    color: var(--primary-teal);
                    text-decoration: none;
                    font-weight: 700;
                }

                .error-msg {
                    background-color: #fee2e2;
                    color: #b91c1c;
                    padding: 10px 15px;
                    border-radius: 8px;
                    margin-bottom: 20px;
                    font-size: 13px;
                    display: flex;
                    align-items: center;
                    gap: 8px;
                }

                /* --- Right Section (Image) --- */
                .image-section {
                    flex: 1.2;
                    padding: 25px;
                    position: relative;
                }

                .car-bg {
                    width: 100%;
                    height: 100%;
                    background: url('/images/register-bike.png') no-repeat center center;
                    background-size: cover;
                    border-radius: 30px;
                    position: relative;
                    overflow: hidden;
                    background-color: #f1f5f9;
                }

                /* --- Responsive --- */
                @media (max-width: 1024px) {
                    .image-section {
                        display: none;
                    }

                    .login-section {
                        padding: 40px 20px;
                    }

                    h1 {
                        font-size: 38px;
                    }
                }

                @media (max-width: 480px) {
                    .btn-register {
                        width: 100%;
                    }

                    .logo-container {
                        top: 20px;
                    }

                    h1 {
                        font-size: 32px;
                    }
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

                    <h1>Create Your <span>New Account</span></h1>

                    <div class="form-container">
                        <c:if test="${not empty error}">
                            <div class="error-msg">
                                <i class="fa-solid fa-circle-exclamation"></i>
                                ${error}
                            </div>
                        </c:if>

                        <form action="/auth/register" method="post">
                            <div class="input-grid">
                                <div class="input-group">
                                    <label>Full Name</label>
                                    <input type="text" name="name" placeholder="John Doe" required>
                                </div>

                                <div class="input-group">
                                    <label>Email ID</label>
                                    <input type="email" name="email" placeholder="name@example.com" required>
                                </div>

                                <div class="input-group">
                                    <label>Phone Number</label>
                                    <input type="text" name="phone" placeholder="+91 XXXXX XXXXX" required>
                                </div>

                                <div class="input-group">
                                    <label>Password</label>
                                    <input type="password" name="password" placeholder="••••••••" required>
                                </div>
                            </div>

                            <button type="submit" class="btn-register">Register Now</button>
                        </form>

                        <div class="login-link">
                            Already have an account? <a href="/auth/login">Login here</a>
                        </div>
                    </div>
                </section>

                <section class="image-section">
                    <div class="car-bg"></div>
                </section>
            </div>

        </body>

        </html>