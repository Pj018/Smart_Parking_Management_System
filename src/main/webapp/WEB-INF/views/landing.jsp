<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Parkware | Smart Parking Solutions</title>
            <!-- Google Fonts -->
            <link
                href="https://fonts.googleapis.com/css2?family=Outfit:wght@500;600;700;800&family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap"
                rel="stylesheet">
            <!-- Font Awesome -->
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
            <style>
                :root {
                    --primary-teal: #2dd4bf;
                    --secondary-teal: #0f766e;
                    --text-main: #f8fafc;
                    --text-secondary: #94a3b8;
                    --bg-dark: #050510;
                    --bg-card: rgba(15, 23, 42, 0.6);
                    --white: #ffffff;
                    --transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                    --neon-glow: 0 0 20px rgba(45, 212, 191, 0.4);
                    --border-glow: 1px solid rgba(45, 212, 191, 0.1);
                }

                * {
                    margin: 0;
                    padding: 0;
                    box-sizing: border-box;
                    scroll-behavior: smooth;
                }

                body {
                    font-family: 'Plus Jakarta Sans', sans-serif;
                    background-color: var(--bg-dark);
                    color: var(--text-main);
                    line-height: 1.6;
                    overflow-x: hidden;
                }

                h1,
                h2,
                h3,
                .logo-text {
                    font-family: 'Outfit', sans-serif;
                }

                /* --- Navigation --- */
                nav {
                    position: fixed;
                    top: 0;
                    width: 100%;
                    padding: 20px 8%;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    z-index: 1000;
                    background: rgba(255, 255, 255, 0.05);
                    backdrop-filter: blur(20px);
                    border-bottom: 1px solid rgba(255, 255, 255, 0.1);
                    transition: var(--transition);
                }

                nav.scrolled {
                    background: rgba(15, 23, 42, 0.9);
                    padding: 15px 8%;
                }

                .logo-container {
                    display: flex;
                    align-items: center;
                    gap: 12px;
                    text-decoration: none;
                }

                .logo-icon {
                    width: 40px;
                    height: 40px;
                    background: linear-gradient(135deg, var(--primary-teal) 0%, #0f766e 100%);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    color: var(--white);
                    border-radius: 10px;
                    font-size: 18px;
                    box-shadow: 0 4px 12px rgba(13, 148, 136, 0.3);
                }

                .logo-text {
                    font-size: 24px;
                    font-weight: 800;
                    color: var(--white);
                    letter-spacing: -0.5px;
                }

                .nav-links {
                    display: flex;
                    gap: 35px;
                    align-items: center;
                }

                .nav-links a {
                    text-decoration: none;
                    color: rgba(255, 255, 255, 0.7);
                    font-weight: 600;
                    transition: var(--transition);
                    font-size: 15px;
                }

                .nav-links a:hover {
                    color: var(--white);
                }

                .btn-nav-login {
                    color: var(--white) !important;
                    padding: 10px 20px;
                }

                .btn-nav-register {
                    background: #f59e0b; /* Golden Yellow */
                    color: #020617 !important;
                    padding: 12px 28px;
                    border-radius: 12px;
                    transition: var(--transition);
                    font-weight: 800;
                    text-transform: uppercase;
                    font-size: 13px;
                    letter-spacing: 0.5px;
                    box-shadow: 0 0 20px rgba(245, 158, 11, 0.4);
                }

                .btn-nav-register:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 0 35px rgba(245, 158, 11, 0.6);
                    background: #fbbf24;
                }

                /* --- Hero Section --- */
                .hero {
                    min-height: 100vh;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    text-align: center;
                    padding: 140px 8% 80px;
                    position: relative;
                    overflow: hidden;
                }

                /* --- Triple Layer Background Slider --- */
                .background-layers {
                    position: absolute;
                    inset: 0;
                    z-index: -1;
                    overflow: hidden;
                    background: #020617;
                }

                .bg-layer {
                    position: absolute;
                    inset: 0;
                    background-size: cover;
                    background-position: center;
                    opacity: 0;
                    transition: opacity 0.9s ease-in-out;
                }

                .bg-layer.active {
                    opacity: 0.4;
                }

                /* Layer offsets for glitch effect */
                .layer-1 { z-index: 1; filter: saturate(1.5) contrast(1.2); }
                .layer-2 { z-index: 2; transform: scale(1.02); mix-blend-mode: color-dodge; opacity: 0; }
                .layer-3 { z-index: 3; transform: scale(0.98); mix-blend-mode: overlay; opacity: 0; }

                .bg-layer.active.layer-2 { opacity: 0.15; }
                .bg-layer.active.layer-3 { opacity: 0.15; }

                .video-overlay {
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: radial-gradient(circle at 50% 50%, rgba(13, 148, 136, 0.05) 0%, rgba(2, 6, 23, 0.8) 100%);
                    z-index: 5;
                }

                /* --- Moving Vehicles --- */
                .moving-vehicles {
                    position: absolute;
                    inset: 0;
                    pointer-events: none;
                    z-index: 2;
                    overflow: hidden;
                }

                .vehicle {
                    position: absolute;
                    font-size: 24px;
                    color: var(--primary-teal);
                    filter: drop-shadow(var(--neon-glow));
                    opacity: 0.6;
                }

                .car-1 { top: 20%; animation: driveRight 15s linear infinite; }
                .car-2 { top: 60%; animation: driveLeft 20s linear infinite 5s; }
                .bike-1 { top: 40%; animation: driveRight 12s linear infinite 2s; }
                .bike-2 { top: 80%; animation: driveLeft 18s linear infinite 8s; }

                @keyframes driveRight {
                    from { left: -100px; transform: scaleX(1); }
                    to { left: 110%; transform: scaleX(1); }
                }

                @keyframes driveLeft {
                    from { right: -100px; transform: scaleX(-1); }
                    to { right: 110%; transform: scaleX(-1); }
                }

                /* --- Futuristic Overlays --- */
                .grid-overlay {
                    position: absolute;
                    inset: 0;
                    background-image: 
                        linear-gradient(rgba(45, 212, 191, 0.05) 1px, transparent 1px),
                        linear-gradient(90deg, rgba(45, 212, 191, 0.05) 1px, transparent 1px);
                    background-size: 50px 50px;
                    pointer-events: none;
                    z-index: 1;
                }

                .scan-line {
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: linear-gradient(to bottom, 
                        transparent 0%, 
                        rgba(45, 212, 191, 0.08) 50%, 
                        transparent 51%);
                    background-size: 100% 8px;
                    animation: scanMove 8s linear infinite;
                    pointer-events: none;
                    z-index: 2;
                }

                @keyframes scanMove {
                    from { transform: translateY(-100%); }
                    to { transform: translateY(100%); }
                }

                .hud-corner {
                    position: absolute;
                    width: 100px;
                    height: 100px;
                    border: 1px solid rgba(45, 212, 191, 0.2);
                    pointer-events: none;
                    z-index: 3;
                }

                .hud-tl { top: 40px; left: 40px; border-right: none; border-bottom: none; }
                .hud-br { bottom: 40px; right: 40px; border-left: none; border-top: none; }

                .hero-content {
                    max-width: 900px;
                }

                .btn-secondary:hover {
                    background: rgba(45, 212, 191, 0.1);
                    border-color: var(--primary-teal);
                    box-shadow: var(--neon-glow);
                }

                /* --- Typography & Buttons --- */
                .slide-content h1 {
                    font-size: 82px;
                    font-weight: 800;
                    line-height: 1.1;
                    color: var(--white);
                    margin-bottom: 25px;
                    letter-spacing: -2px;
                    text-align: center;
                }

                .slide-content h1 span {
                    color: #2dd4bf;
                }

                .slide-content p {
                    font-size: 20px;
                    color: rgba(255, 255, 255, 0.8);
                    margin-bottom: 45px;
                    max-width: 650px;
                    margin-left: auto;
                    margin-right: auto;
                    text-align: center;
                }

                .hero-btns {
                    display: flex;
                    gap: 20px;
                    justify-content: center;
                }

                .btn-primary {
                    background: linear-gradient(to right, var(--primary-teal), #0d9488);
                    color: #020617 !important;
                    text-decoration: none;
                    padding: 18px 40px;
                    border-radius: 14px;
                    font-weight: 800;
                    font-size: 16px;
                    box-shadow: var(--neon-glow);
                    transition: var(--transition);
                    border: none;
                    cursor: pointer;
                    text-transform: uppercase;
                    letter-spacing: 1px;
                }

                .btn-primary:hover {
                    transform: translateY(-3px);
                    box-shadow: 0 20px 40px rgba(13, 148, 136, 0.35);
                }

                .btn-secondary {
                    background: transparent;
                    color: var(--primary-teal) !important;
                    text-decoration: none;
                    padding: 18px 40px;
                    border-radius: 14px;
                    font-weight: 800;
                    font-size: 16px;
                    border: 1px solid var(--primary-teal);
                    transition: var(--transition);
                    text-transform: uppercase;
                    letter-spacing: 1px;
                }

                .btn-priority {
                    border-color: #f59e0b !important;
                    color: #f59e0b !important;
                }

                .btn-priority:hover {
                    background: rgba(245, 158, 11, 0.1) !important;
                    box-shadow: 0 0 20px rgba(245, 158, 11, 0.3) !important;
                }

                /* --- Slider Styles --- */
                .hero-slider {
                    position: absolute;
                    inset: 0;
                    display: flex;
                    z-index: 10;
                }

                .slide {
                    position: absolute;
                    inset: 0;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    opacity: 0;
                    visibility: hidden;
                    transition: all 1s ease-in-out;
                    padding: 140px 8% 80px;
                }

                .slide.active {
                    opacity: 1;
                    visibility: visible;
                }

                .slide-content {
                    max-width: 900px;
                    transform: translateY(30px);
                    transition: all 0.8s cubic-bezier(0.19, 1, 0.22, 1) 0.3s;
                }

                .slide.active .slide-content {
                    transform: translateY(0);
                }

                .slider-dots {
                    position: absolute;
                    bottom: 40px;
                    left: 50%;
                    transform: translateX(-50%);
                    display: flex;
                    gap: 15px;
                    z-index: 20;
                }

                .dot {
                    width: 40px;
                    height: 4px;
                    background: rgba(255, 255, 255, 0.3);
                    border-radius: 2px;
                    cursor: pointer;
                    transition: var(--transition);
                }

                .dot.active {
                    background: var(--primary-teal);
                    width: 60px;
                }

                /* --- Fee Estimator --- */
                .estimator-wrap {
                    padding: 0 8%;
                    margin-top: -60px;
                    position: relative;
                    z-index: 10;
                }

                .estimator-card {
                    background: var(--bg-card);
                    backdrop-filter: blur(20px);
                    padding: 40px;
                    border-radius: 24px;
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                    gap: 30px;
                    align-items: end;
                    border: var(--border-glow);
                    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
                }

                .input-group label {
                    display: block;
                    font-size: 13px;
                    font-weight: 700;
                    text-transform: uppercase;
                    color: var(--text-secondary);
                    margin-bottom: 12px;
                    letter-spacing: 1px;
                }

                .input-field {
                    width: 100%;
                    height: 55px;
                    background: rgba(255, 255, 255, 0.03);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    border-radius: 12px;
                    padding: 0 20px;
                    font-family: inherit;
                    font-weight: 600;
                    color: var(--white);
                    outline: none;
                    transition: var(--transition);
                }

                .input-field:focus {
                    border-color: var(--primary-teal);
                    background: rgba(45, 212, 191, 0.05);
                }

                .result-box {
                    background: rgba(13, 148, 136, 0.05);
                    padding: 20px;
                    border-radius: 16px;
                    text-align: center;
                }

                .result-label {
                    font-size: 12px;
                    font-weight: 700;
                    color: var(--primary-teal);
                    text-transform: uppercase;
                    display: block;
                    margin-bottom: 5px;
                }

                .result-value {
                    font-size: 36px;
                    font-weight: 800;
                    color: var(--text-main);
                    font-family: 'Outfit', sans-serif;
                }

                /* --- Stats Section --- */
                .stats {
                    padding: 120px 8%;
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                    gap: 40px;
                    text-align: center;
                }

                /* --- Stats & Professional Cards --- */
                .stats {
                    padding: 80px 8%;
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
                    gap: 30px;
                }

                .stat-card {
                    background: var(--bg-card);
                    padding: 40px;
                    border-radius: 24px;
                    border: var(--border-glow);
                    text-align: center;
                    transition: var(--transition);
                    position: relative;
                    overflow: hidden;
                    backdrop-filter: blur(10px);
                }

                .stat-card::before {
                    content: '';
                    position: absolute;
                    inset: 0;
                    background: linear-gradient(45deg, transparent, rgba(45, 212, 191, 0.05), transparent);
                    transform: translateX(-100%);
                    transition: 0.6s;
                }

                .stat-card:hover {
                    transform: translateY(-10px);
                    border-color: var(--primary-teal);
                    box-shadow: var(--neon-glow);
                }

                .stat-card:hover::before {
                    transform: translateX(100%);
                }

                .stat-icon {
                    font-size: 32px;
                    color: var(--primary-teal);
                    margin-bottom: 20px;
                    filter: drop-shadow(0 0 10px rgba(45, 212, 191, 0.3));
                }

                .stat-card h3 {
                    font-size: 48px;
                    font-weight: 800;
                    color: var(--white);
                    margin-bottom: 5px;
                    letter-spacing: -2px;
                }

                .stat-card p {
                    font-size: 14px;
                    text-transform: uppercase;
                    font-weight: 700;
                    letter-spacing: 2px;
                    color: var(--text-secondary);
                }

                /* --- How It Works --- */
                .section-header {
                    text-align: center;
                    margin-bottom: 70px;
                    padding: 0 8%;
                }

                .section-header h2 {
                    font-size: 48px;
                    font-weight: 800;
                    color: var(--text-main);
                    margin-bottom: 15px;
                }

                .section-header p {
                    color: var(--text-secondary);
                    font-size: 18px;
                    max-width: 600px;
                    margin: 0 auto;
                }

                .steps-container {
                    padding: 0 8% 120px;
                    display: grid;
                    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                    gap: 50px;
                }

                .step-card {
                    background: var(--bg-card);
                    padding: 50px 40px;
                    border-radius: 24px;
                    transition: var(--transition);
                    border: var(--border-glow);
                    backdrop-filter: blur(10px);
                }

                .step-card:hover {
                    transform: translateY(-10px);
                    border-color: var(--primary-teal);
                    box-shadow: 0 20px 40px rgba(45, 212, 191, 0.1);
                }

                .step-num {
                    width: 50px;
                    height: 50px;
                    background: var(--text-main);
                    color: var(--white);
                    border-radius: 12px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 800;
                    font-size: 20px;
                    margin-bottom: 30px;
                }

                .step-card h3 {
                    font-size: 24px;
                    margin-bottom: 15px;
                }

                .step-card p {
                    color: var(--text-secondary);
                }

                /* --- About Section --- */
                .about-section {
                    padding: 120px 8%;
                    background: #020617;
                    display: flex;
                    align-items: center;
                    gap: 80px;
                    border-top: var(--border-glow);
                }

                .about-image {
                    flex: 1;
                    position: relative;
                }

                .about-card-feature {
                    background: var(--bg-card);
                    padding: 0;
                    border-radius: 30px;
                    border: var(--border-glow);
                    position: relative;
                    overflow: hidden;
                    box-shadow: 0 20px 40px rgba(0,0,0,0.3);
                }

                .about-image img {
                    width: 100%;
                    height: 100%;
                    object-fit: cover;
                    display: block;
                    transition: transform 0.5s;
                }

                .about-card-feature:hover img {
                    transform: scale(1.05);
                }

                .about-card-content {
                    padding: 40px;
                    position: relative;
                }

                .about-card-feature::before {
                    content: '';
                    position: absolute;
                    top: 0;
                    left: 0;
                    width: 5px;
                    height: 100%;
                    background: var(--primary-teal);
                }

                .about-content {
                    flex: 1.2;
                }

                .about-pill {
                    display: inline-block;
                    padding: 6px 16px;
                    background: rgba(13, 148, 136, 0.1);
                    color: var(--primary-teal);
                    border-radius: 100px;
                    font-size: 13px;
                    font-weight: 700;
                    text-transform: uppercase;
                    margin-bottom: 25px;
                    letter-spacing: 1px;
                }

                .about-content h2 {
                    font-size: 48px;
                    margin-bottom: 30px;
                    line-height: 1.2;
                }

                .about-content p {
                    color: var(--text-secondary);
                    font-size: 18px;
                    margin-bottom: 35px;
                }

                .about-list {
                    list-style: none;
                }

                .about-list li {
                    display: flex;
                    align-items: center;
                    gap: 15px;
                    margin-bottom: 20px;
                    font-weight: 600;
                    color: var(--text-main);
                }

                .about-list i {
                    color: var(--primary-teal);
                }

                /* --- Wall of Love --- */
                .reviews-section {
                    padding: 80px 8%;
                    background: #020617;
                }

                .masonry-grid {
                    columns: 3;
                    column-gap: 30px;
                }

                @media (max-width: 900px) { .masonry-grid { columns: 2; } }
                @media (max-width: 600px) { .masonry-grid { columns: 1; } }

                .review-card {
                    break-inside: avoid;
                    background: var(--bg-card);
                    backdrop-filter: blur(10px);
                    border-radius: 20px;
                    padding: 30px;
                    margin-bottom: 30px;
                    border: var(--border-glow);
                    transition: var(--transition);
                }

                .review-card:hover {
                    transform: translateY(-5px);
                    border-color: var(--primary-teal);
                    box-shadow: var(--neon-glow);
                }

                .reviewer-info {
                    display: flex;
                    align-items: center;
                    gap: 15px;
                    margin-bottom: 20px;
                }

                .reviewer-avatar {
                    width: 45px;
                    height: 45px;
                    background: linear-gradient(135deg, var(--primary-teal), #0f766e);
                    border-radius: 50%;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-weight: 800;
                    color: #fff;
                    font-size: 18px;
                }

                .reviewer-details h4 {
                    font-size: 16px;
                    margin-bottom: 2px;
                }

                .verified-badge {
                    font-size: 10px;
                    color: var(--primary-teal);
                    text-transform: uppercase;
                    font-weight: 800;
                    letter-spacing: 1px;
                    display: flex;
                    align-items: center;
                    gap: 4px;
                }

                .stars {
                    color: #fbbf24;
                    font-size: 12px;
                    margin-bottom: 12px;
                }

                .review-comment {
                    font-size: 15px;
                    color: var(--text-secondary);
                    font-style: italic;
                    line-height: 1.6;
                }


                /* --- Footer --- */
                footer {
                    background: #020617;
                    padding: 100px 8% 50px;
                    color: var(--text-main);
                    border-top: var(--border-glow);
                }

                .footer-grid {
                    display: grid;
                    grid-template-columns: 2fr 1fr 1fr 1fr;
                    gap: 80px;
                    margin-bottom: 80px;
                }

                .footer-brand p {
                    color: #94a3b8;
                    margin-top: 25px;
                    max-width: 300px;
                }

                .footer-links h4 {
                    font-family: 'Outfit', sans-serif;
                    font-size: 18px;
                    margin-bottom: 25px;
                }

                .footer-links ul {
                    list-style: none;
                }

                .footer-links li {
                    margin-bottom: 15px;
                }

                .footer-links a {
                    color: #94a3b8;
                    text-decoration: none;
                    transition: var(--transition);
                }

                .footer-links a:hover {
                    color: var(--primary-teal);
                }

                .footer-bottom {
                    padding-top: 40px;
                    border-top: 1px solid rgba(255, 255, 255, 0.1);
                    display: flex;
                    justify-content: space-between;
                    color: #64748b;
                    font-size: 14px;
                }

                /* --- Role Info Modal --- */
                .role-modal {
                    display: none;
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: rgba(15, 23, 42, 0.9);
                    backdrop-filter: blur(10px);
                    z-index: 2000;
                    align-items: center;
                    justify-content: center;
                }

                .role-modal.active {
                    display: flex;
                }

                /* --- How It Works Expanded with Video --- */
                .how-it-works-wrap {
                    padding: 80px 8%;
                    display: grid;
                    grid-template-columns: 1fr 1fr;
                    gap: 80px;
                    align-items: center;
                    background: #020617;
                }

                @media (max-width: 1024px) {
                    .how-it-works-wrap {
                        grid-template-columns: 1fr;
                        text-align: center;
                    }
                }

                .phone-mockup {
                    position: relative;
                    width: 320px;
                    height: 650px;
                    background: #050510;
                    border: 12px solid #1e293b;
                    border-radius: 40px;
                    margin: 0 auto;
                    box-shadow: 0 50px 100px rgba(0,0,0,0.5), var(--neon-glow);
                    overflow: hidden;
                    animation: float 6s ease-in-out infinite;
                }

                @keyframes float {
                    0%, 100% { transform: translateY(0); }
                    50% { transform: translateY(-20px); }
                }

                .phone-screen {
                    width: 100%;
                    height: 100%;
                    background: #020617;
                    position: relative;
                    overflow: hidden;
                }

                .demo-video {
                    width: 100%;
                    height: 100%;
                    object-fit: cover;
                }

                .video-overlay-text {
                    position: absolute;
                    bottom: 40px;
                    left: 0;
                    width: 100%;
                    text-align: center;
                    background: linear-gradient(transparent, rgba(2,6,23,0.9));
                    padding: 20px;
                    color: var(--primary-teal);
                    font-size: 14px;
                    font-weight: 800;
                    text-transform: uppercase;
                    letter-spacing: 2px;
                }

                .steps-side {
                    display: flex;
                    flex-direction: column;
                    gap: 30px;
                }

                .step-feature {
                    display: flex;
                    gap: 25px;
                    padding: 30px;
                    background: var(--bg-card);
                    border-radius: 20px;
                    border: var(--border-glow);
                    transition: var(--transition);
                }

                .step-feature:hover {
                    transform: translateX(10px);
                    border-color: var(--primary-teal);
                    background: rgba(45, 212, 191, 0.05);
                }

                .step-icon-box {
                    width: 60px;
                    height: 60px;
                    background: rgba(13, 148, 136, 0.1);
                    color: var(--primary-teal);
                    border-radius: 12px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    font-size: 24px;
                    flex-shrink: 0;
                }

                /* --- Live Parking Simulator --- */
                .mini-app {
                    height: 100%;
                    width: 100%;
                    padding: 20px;
                    display: flex;
                    flex-direction: column;
                    gap: 15px;
                }

                .mini-header {
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                }

                .mini-pill {
                    background: rgba(45, 212, 191, 0.2);
                    color: var(--primary-teal);
                    padding: 4px 10px;
                    border-radius: 20px;
                    font-size: 10px;
                    font-weight: 800;
                    text-transform: uppercase;
                }

                .parking-grid-mini {
                    display: grid;
                    grid-template-columns: repeat(2, 1fr);
                    gap: 10px;
                    flex: 1;
                }

                .mini-lane {
                    display: flex;
                    flex-direction: column;
                    gap: 6px;
                }

                .mini-slot {
                    height: 60px;
                    background: rgba(255, 255, 255, 0.03);
                    border: 1px dashed rgba(255, 255, 255, 0.1);
                    border-radius: 6px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    position: relative;
                }

                .mini-slot.available {
                    background: rgba(16, 185, 129, 0.1);
                    border-style: solid;
                    border-color: rgba(16, 185, 129, 0.3);
                }

                .mini-slot.occupied {
                    background: rgba(244, 63, 94, 0.1);
                    border-style: solid;
                    border-color: rgba(244, 63, 94, 0.2);
                }

                .mini-vehicle {
                    font-size: 28px;
                    animation: subtlePulse 2s infinite ease-in-out;
                }

                .mini-car { color: #94a3b8; }
                .mini-bike { color: #f59e0b; }

                @keyframes subtlePulse {
                    0%, 100% { transform: scale(1); opacity: 0.8; }
                    50% { transform: scale(1.05); opacity: 1; }
                }

                .path-line {
                    position: absolute;
                    width: 4px;
                    background: var(--primary-teal);
                    height: 0;
                    left: 50%;
                    transform: translateX(-50%);
                    box-shadow: var(--neon-glow);
                    animation: drawLine 3s infinite;
                }

                @keyframes drawLine {
                    0% { height: 0; top: 0; }
                    50% { height: 100%; top: 0; }
                    100% { height: 100%; top: 100%; }
                }

                .role-card {
                    background: var(--bg-card);
                    backdrop-filter: blur(25px);
                    border: var(--border-glow);
                    width: 90%;
                    max-width: 600px;
                    border-radius: 30px;
                    padding: 50px;
                    position: relative;
                    animation: slideUp 0.5s cubic-bezier(0.19, 1, 0.22, 1);
                    box-shadow: 0 20px 50px rgba(0, 0, 0, 0.5);
                }

                @keyframes slideUp {
                    from {
                        transform: translateY(50px);
                        opacity: 0;
                    }

                    to {
                        transform: translateY(0);
                        opacity: 1;
                    }
                }

                .close-role {
                    position: absolute;
                    top: 30px;
                    right: 30px;
                    font-size: 24px;
                    cursor: pointer;
                    color: #94a3b8;
                }

                .role-header {
                    margin-bottom: 30px;
                }

                .role-header i {
                    font-size: 40px;
                    color: var(--primary-teal);
                    margin-bottom: 20px;
                }

                .role-header h2 {
                    font-size: 32px;
                    color: var(--text-main);
                    margin-bottom: 10px;
                }

                .role-steps {
                    display: grid;
                    gap: 20px;
                }

                .role-step {
                    display: flex;
                    gap: 20px;
                    align-items: flex-start;
                }

                .step-icon {
                    width: 40px;
                    height: 40px;
                    background: rgba(13, 148, 136, 0.1);
                    color: var(--primary-teal);
                    border-radius: 10px;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    flex-shrink: 0;
                    font-weight: 700;
                }

                .step-info h4 {
                    font-size: 16px;
                    color: var(--text-main);
                    margin-bottom: 4px;
                }

                .step-info p {
                    font-size: 14px;
                    color: var(--text-secondary);
                    line-height: 1.5;
                }

                .role-btn-wrap {
                    margin-top: 40px;
                    display: flex;
                    gap: 15px;
                }

                .btn-go {
                    background: var(--text-main);
                    color: white;
                    padding: 14px 30px;
                    border-radius: 12px;
                    text-decoration: none;
                    font-weight: 700;
                    font-size: 14px;
                }

                @media (max-width: 1024px) {
                    .hero h1 {
                        font-size: 60px;
                    }

                    .footer-grid {
                        grid-template-columns: 1fr 1fr;
                        gap: 40px;
                    }
                }

                @media (max-width: 768px) {
                    .nav-links {
                        display: none;
                    }

                    .hero h1 {
                        font-size: 48px;
                    }

                    .hero-btns {
                        flex-direction: column;
                    }

                    .estimator-card {
                        grid-template-columns: 1fr;
                    }
                }

                /* --- Live Mapping --- */
                .live-mapping {
                    padding: 80px 8%;
                    background: #0d1b2a;
                    color: #e0e1dd;
                }

                .zone-title {
                    font-size: 24px;
                    font-weight: 800;
                    margin-bottom: 25px;
                    color: #a8dadc;
                    font-family: 'Outfit', sans-serif;
                    border-bottom: 1px solid rgba(168, 218, 220, 0.2);
                    padding-bottom: 10px;
                }

                .slots-grid {
                    display: grid;
                    grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
                    gap: 15px;
                    margin-bottom: 50px;
                }

                .slot-box {
                    background: #10b981;
                    padding: 20px 10px;
                    border-radius: 16px;
                    text-align: center;
                    transition: var(--transition);
                    border: 1px solid rgba(255, 255, 255, 0.05);
                    cursor: pointer;
                    position: relative;
                }

                .slot-box:hover {
                    transform: scale(1.08);
                    box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
                    z-index: 5;
                }

                .slot-box.occupied {
                    background: #f43f5e;
                }

                .slot-box.reserved {
                    background: #f59e0b;
                }

                .slot-box h4 {
                    font-size: 18px;
                    font-weight: 800;
                    margin-bottom: 5px;
                    color: white;
                }

                .slot-box span {
                    font-size: 11px;
                    font-weight: 700;
                    text-transform: uppercase;
                    opacity: 0.9;
                    color: white;
                }

                .status-legend {
                    display: flex;
                    gap: 20px;
                    margin-bottom: 30px;
                    justify-content: flex-start;
                    flex-wrap: wrap;
                }

                .legend-item {
                    display: flex;
                    align-items: center;
                    gap: 10px;
                    font-size: 14px;
                    font-weight: 600;
                    color: #94a3b8;
                    padding: 8px 12px;
                    background: rgba(255, 255, 255, 0.03);
                    border-radius: 8px;
                    border: 1px solid rgba(255, 255, 255, 0.05);
                }

                .legend-color {
                    width: 14px;
                    height: 14px;
                    border-radius: 4px;
                    box-shadow: 0 0 10px currentColor;
                }

                .floor-tabs {
                    display: flex;
                    gap: 15px;
                    margin-bottom: 30px;
                    flex-wrap: wrap;
                }

                .floor-btn {
                    padding: 10px 25px;
                    background: rgba(255, 255, 255, 0.05);
                    border: 1px solid rgba(168, 218, 220, 0.2);
                    color: #fff;
                    border-radius: 30px;
                    cursor: pointer;
                    font-weight: 700;
                    transition: var(--transition);
                }

                .floor-btn.active {
                    background: #0d9488;
                    border-color: #0d9488;
                }

                .floor-section {
                    display: none;
                }

                .floor-section.active {
                    display: block;
                }



                .tooltip {
                    position: absolute;
                    bottom: 110%;
                    left: 50%;
                    transform: translateX(-50%);
                    background: #1e293b;
                    color: var(--primary-teal);
                    padding: 8px 14px;
                    border-radius: 8px;
                    font-size: 12px;
                    font-weight: 700;
                    white-space: nowrap;
                    pointer-events: none;
                    opacity: 0;
                    transition: var(--transition);
                    border: 1px solid var(--primary-teal);
                    box-shadow: var(--neon-glow);
                    z-index: 100;
                }

                .slot-box:hover .tooltip {
                    opacity: 1;
                    bottom: 125%;
                }

                @media (max-width: 768px) {
                    .slots-grid {
                        grid-template-columns: repeat(auto-fill, minmax(80px, 1fr));
                    }
                }

                /* --- FAQ Section --- */
                .faq-section {
                    padding: 120px 8%;
                    background: #020617;
                    border-top: var(--border-glow);
                }

                .faq-container {
                    max-width: 800px;
                    margin: 0 auto;
                }

                .faq-item {
                    margin-bottom: 15px;
                    border: var(--border-glow);
                    border-radius: 12px;
                    overflow: hidden;
                    transition: var(--transition);
                    background: rgba(255, 255, 255, 0.02);
                }

                .faq-question {
                    padding: 22px 25px;
                    background: transparent;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    cursor: pointer;
                    font-weight: 700;
                    color: var(--text-main);
                    transition: var(--transition);
                }

                .faq-question:hover {
                    background: rgba(13, 148, 136, 0.05);
                }

                .faq-question i {
                    transition: transform 0.3s;
                    color: var(--primary-teal);
                    font-size: 14px;
                }

                .faq-item.active .faq-question i {
                    transform: rotate(180deg);
                }

                .faq-answer {
                    padding: 0 25px;
                    max-height: 0;
                    overflow: hidden;
                    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                    background: transparent;
                    color: var(--text-secondary);
                    line-height: 1.6;
                    font-size: 15px;
                    opacity: 0;
                }

                .faq-item.active .faq-answer {
                    padding: 20px 25px;
                    max-height: 500px;
                    opacity: 1;
                    border-top: 1px solid rgba(45, 212, 191, 0.1);
                }

                .faq-item:hover {
                    border-color: rgba(45, 212, 191, 0.4);
                    background: rgba(255, 255, 255, 0.04);
                }

                .faq-item.active {
                    border-color: var(--primary-teal);
                    background: rgba(45, 212, 191, 0.05);
                    box-shadow: 0 0 30px rgba(45, 212, 191, 0.1);
                }

                /* --- Preloader & Scroll Reveal --- */
                .preloader {
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: #020617;
                    display: flex;
                    flex-direction: column;
                    align-items: center;
                    justify-content: center;
                    z-index: 3000;
                    transition: opacity 1s cubic-bezier(0.19, 1, 0.22, 1);
                }

                .radar-wrap {
                    position: relative;
                    width: 120px;
                    height: 120px;
                    border: 2px solid rgba(45, 212, 191, 0.1);
                    border-radius: 50%;
                    margin-bottom: 30px;
                }

                .radar-pulse {
                    position: absolute;
                    inset: 0;
                    background: radial-gradient(circle, rgba(45, 212, 191, 0.2) 0%, transparent 70%);
                    border-radius: 50%;
                    animation: radarPulse 2s infinite;
                }

                .radar-beam {
                    position: absolute;
                    top: 50%;
                    left: 50%;
                    width: 50%;
                    height: 2px;
                    background: linear-gradient(to right, transparent, var(--primary-teal));
                    transform-origin: left;
                    animation: radarRotate 2s linear infinite;
                }

                @keyframes radarPulse {
                    0% { transform: scale(0.8); opacity: 0; }
                    50% { opacity: 0.5; }
                    100% { transform: scale(1.5); opacity: 0; }
                }

                @keyframes radarRotate {
                    from { transform: rotate(0deg); }
                    to { transform: rotate(360deg); }
                }

                .preloader-text {
                    font-family: 'Outfit', sans-serif;
                    color: var(--primary-teal);
                    font-size: 14px;
                    font-weight: 800;
                    letter-spacing: 4px;
                    text-transform: uppercase;
                    animation: blink 1.5s infinite;
                }

                @keyframes blink {
                    0%, 100% { opacity: 1; }
                    50% { opacity: 0.3; }
                }

                /* Reveal on Scroll classes */
                .reveal {
                    opacity: 0;
                    transform: translateY(40px);
                    transition: all 1s cubic-bezier(0.19, 1, 0.22, 1);
                }

                .reveal.active {
                    opacity: 1;
                    transform: translateY(0);
                }

                /* --- Footer Enhanced --- */

                /* --- Footer Enhanced --- */
                .newsletter-form {
                    display: flex;
                    gap: 10px;
                    margin-top: 20px;
                }

                .news-input {
                    background: rgba(255, 255, 255, 0.05);
                    border: 1px solid rgba(255, 255, 255, 0.1);
                    padding: 12px 20px;
                    border-radius: 10px;
                    color: #fff;
                    flex: 1;
                }

                .news-btn {
                    background: var(--primary-teal);
                    color: #020617;
                    border: none;
                    padding: 12px 25px;
                    border-radius: 10px;
                    font-weight: 800;
                    cursor: pointer;
                }

                .social-links {
                    display: flex;
                    gap: 15px;
                    margin-top: 25px;
                }

                .social-link {
                    width: 40px;
                    height: 40px;
                    border-radius: 50%;
                    background: rgba(255, 255, 255, 0.05);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    color: var(--text-secondary);
                    transition: var(--transition);
                }

                .social-link:hover {
                    color: var(--primary-teal);
                    background: rgba(45, 212, 191, 0.1);
                    transform: translateY(-3px);
                }
            </style>
        </head>

        <body>
            <div class="preloader" id="preloader">
                <div class="radar-wrap">
                    <div class="radar-pulse"></div>
                    <div class="radar-beam"></div>
                </div>
                <div class="preloader-text">System Scanning...</div>
            </div>

            <nav>
                <a href="/" class="logo-container">
                    <div class="logo-icon"><i class="fa-solid fa-cube"></i></div>
                    <span class="logo-text">PARKWARE</span>
                </a>
                <div class="nav-links">
                    <a href="#how-it-works">How it Works</a>
                    <a href="#live-status">Live Status</a>
                    <a href="#about">About</a>
                    <a href="#stats">Impact</a>
                    <a href="/auth/login" class="btn-nav-login">Login</a>
                    <a href="/auth/register" class="btn-nav-register">Join Now</a>
                </div>
            </nav>

            <section class="hero" id="hero-carousel">
                <div class="background-layers">
                    <!-- Layer 1: Main -->
                    <div id="layer-1" class="bg-layer layer-1 active"></div>
                    <!-- Layer 2: Gloss/Motion -->
                    <div id="layer-2" class="bg-layer layer-2 active"></div>
                    <!-- Layer 3: Depth -->
                    <div id="layer-3" class="bg-layer layer-3 active"></div>
                    
                    <div class="grid-overlay"></div>
                    <div class="moving-vehicles">
                        <div class="vehicle car-1"><i class="fa-solid fa-car"></i></div>
                        <div class="vehicle bike-1"><i class="fa-solid fa-motorcycle"></i></div>
                        <div class="vehicle car-2"><i class="fa-solid fa-car-side"></i></div>
                        <div class="vehicle bike-2"><i class="fa-solid fa-motorcycle"></i></div>
                    </div>
                    <div class="scan-line"></div>
                    <div class="video-overlay"></div>
                    <div class="hud-corner hud-tl"></div>
                    <div class="hud-corner hud-br"></div>
                </div>

                <div class="hero-slider">
                    <!-- Slide 1: Original Content -->
                    <div class="slide active">
                        <div class="slide-content">
                            <h1>Smarter Parking For <span>Nexus Grand Mall.</span></h1>
                            <p>The premium parking reservation system for Velachery, Chennai. Secure your spot in
                                seconds, scan, and park.</p>
                            <div class="hero-btns">
                                <a href="/auth/register" class="btn-primary">Get Your First Slot</a>
                                <a href="#how-it-works" class="btn-secondary">Explore Features</a>
                            </div>
                        </div>
                    </div>

                    <!-- Slide 2: Navigation Focus -->
                    <div class="slide">
                        <div class="slide-content">
                            <h1>Precision Navigation. <span>Virtual Map.</span></h1>
                            <p>Our real-time sensors guide you exactly where to go. No circles, no detours—just the
                                shortest path to your spot.</p>
                            <div class="hero-btns">
                                <a href="/user/slots" class="btn-primary">View Live Map</a>
                                <a href="#live-status" class="btn-secondary btn-priority">Check Availability</a>
                            </div>
                        </div>
                    </div>

                    <!-- Slide 3: Payment Focus -->
                    <div class="slide">
                        <div class="slide-content">
                            <h1>Scan. Park. <span>Go Fast.</span></h1>
                            <p>Integrated digital payments mean no tickets, no cash, and no waiting at the gate.
                                Experience a frictionless exit every time.</p>
                            <div class="hero-btns">
                                <a href="/auth/register" class="btn-primary">Setup Wallet</a>
                                <a href="#pricing" class="btn-secondary">View Rates</a>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="slider-dots">
                    <div class="dot active" onclick="goToSlide(0)"></div>
                    <div class="dot" onclick="goToSlide(1)"></div>
                    <div class="dot" onclick="goToSlide(2)"></div>
                </div>
            </section>

            <div class="estimator-wrap reveal">
                <div class="estimator-card">
                    <div class="input-group">
                        <label>Vehicle Category</label>
                        <select id="vehicleType" class="input-field">
                            <option value="50">Car / SUV (Premium)</option>
                            <option value="20">Two Wheeler (Standard)</option>
                        </select>
                    </div>
                    <div class="input-group">
                        <label>Estimated Duration (Hrs)</label>
                        <input type="number" id="duration" class="input-field" value="2" min="1" max="24">
                    </div>
                    <div class="result-box">
                        <span class="result-label">Total Booking Fee</span>
                        <div class="result-value">₹<span id="estimatedFee">100</span></div>
                    </div>
                </div>
            </div>

            <section class="stats reveal" id="stats">
                <div class="stat-card">
                    <i class="fa-solid fa-car-rear stat-icon"></i>
                    <h3>450+</h3>
                    <p>Smart Slots</p>
                </div>
                <div class="stat-card">
                    <i class="fa-solid fa-users stat-icon"></i>
                    <h3>1.2k</h3>
                    <p>Daily Shoppers</p>
                </div>
                <div class="stat-card">
                    <i class="fa-solid fa-wifi stat-icon"></i>
                    <h3>100%</h3>
                    <p>Contactless</p>
                </div>
                <div class="stat-card">
                    <i class="fa-solid fa-video stat-icon"></i>
                    <h3>24/7</h3>
                    <p>Live Monitoring</p>
                </div>
            </section>

            <section class="how-it-works-wrap reveal" id="how-it-works">
                <div class="steps-side">
                    <div class="section-header" style="text-align: left; padding: 0; margin-bottom: 40px;">
                        <span class="about-pill">Visual Guide</span>
                        <h2>The Future of Parking.</h2>
                        <p>Experience the seamless flow from reservation to exit.</p>
                    </div>

                    <div class="step-feature">
                        <div class="step-icon-box"><i class="fa-solid fa-mobile-screen-button"></i></div>
                        <div>
                            <h3>01. Instant Reservation</h3>
                            <p>Pick your slot on the live map and book in 2 taps. Your spot is locked immediately.</p>
                        </div>
                    </div>

                    <div class="step-feature">
                        <div class="step-icon-box"><i class="fa-solid fa-route"></i></div>
                        <div>
                            <h3>02. Indoor Pathfinding</h3>
                            <p>Once you enter, the app shows the quickest path to your spot with glowing indicators.</p>
                        </div>
                    </div>

                    <div class="step-feature">
                        <div class="step-icon-box"><i class="fa-solid fa-qrcode"></i></div>
                        <div>
                            <h3>03. Frictionless Exit</h3>
                            <p>No paper tickets. Total automated billing via wallet. Just drive out and smile.</p>
                        </div>
                    </div>
                </div>

                <div class="video-side">
                    <div class="phone-mockup">
                        <div class="phone-screen">
                            <div class="mini-app">
                                <div class="mini-header">
                                    <div class="mini-pill">LIVE • FLOOR 2</div>
                                    <i class="fa-solid fa-battery-three-quarters" style="font-size: 12px; color: #64748b;"></i>
                                </div>
                                <div class="parking-grid-mini">
                                    <div class="mini-lane">
                                        <div class="mini-slot occupied">
                                            <i class="fa-solid fa-car mini-vehicle mini-car"></i>
                                        </div>
                                        <div class="mini-slot occupied">
                                            <i class="fa-solid fa-motorcycle mini-vehicle mini-bike"></i>
                                        </div>
                                        <div class="mini-slot available">
                                            <div class="path-line"></div>
                                            <span style="font-size: 8px; color: var(--primary-teal); font-weight: 800;">RESERVE</span>
                                        </div>
                                    </div>
                                    <div class="mini-lane">
                                        <div class="mini-slot occupied">
                                            <i class="fa-solid fa-car-side mini-vehicle mini-car"></i>
                                        </div>
                                        <div class="mini-slot available">
                                            <span style="font-size: 10px; color: #10b981;">FREE</span>
                                        </div>
                                        <div class="mini-slot occupied">
                                            <i class="fa-solid fa-motorcycle mini-vehicle mini-bike"></i>
                                        </div>
                                    </div>
                                </div>
                                <div class="mini-footer" style="padding-top: 10px; border-top: 1px solid rgba(255,255,255,0.05); text-align: center;">
                                    <strong style="font-size: 12px; color: var(--primary-teal);">[ SCAN QR TO ENTER ]</strong>
                                </div>
                            </div>
                            <div class="video-overlay-text">Live Vision Sensor</div>
                        </div>
                    </div>
                </div>
            </section>

            <section class="live-mapping reveal" id="live-status">
                <div class="section-header" style="text-align: left; margin-bottom: 30px; padding: 0;">
                    <h2 style="color: #ffffff; font-size: 36px; margin-bottom: 10px;">Live Mall Map</h2>
                    <p style="color: #94a3b8; font-size: 16px;">Real-time availability for all floors. Updates every
                        10s.</p>
                </div>

                <div class="status-legend">
                    <div class="legend-item">
                        <div class="legend-color" style="background: #10b981;"></div> Available
                    </div>
                    <div class="legend-item">
                        <div class="legend-color" style="background: #f43f5e;"></div> Occupied
                    </div>
                    <div class="legend-item">
                        <div class="legend-color" style="background: #f59e0b;"></div> Reserved
                    </div>
                </div>

                <div class="floor-tabs">
                    <c:forEach var="floor" items="${floors}" varStatus="status">
                        <button class="floor-btn ${status.first ? 'active' : ''}"
                            onclick="showFloor('${floor.name}')">${floor.name}</button>
                    </c:forEach>
                </div>

                <div id="floors-container">
                    <c:forEach var="floor" items="${floors}" varStatus="floorStatus">
                        <div id="floor-${floor.name}" class="floor-section ${floorStatus.first ? 'active' : ''}">
                            <c:set var="zones" value="${floor.zones}" />
                            <c:forEach var="zone" items="${zones}">
                                <h3 class="zone-title">Zone ${zone.name} (${zone.type})</h3>
                                <div class="slots-grid" id="grid-${floor.name}-${zone.name}">
                                    <c:forEach var="slot" items="${allSlots}">
                                        <c:if test="${slot.zone.id eq zone.id}">
                                            <div class="slot-box ${slot.status ne 'AVAILABLE' ? (slot.status eq 'RESERVED' ? 'reserved' : 'occupied') : ''}"
                                                onclick="window.location.href='/auth/login'">
                                                <h4>${slot.slotNumber}</h4>
                                                <span style="display: block; margin-top: 5px; font-size: 10px;">
                                                    ${slot.status eq 'AVAILABLE' ? slot.type : slot.status}
                                                </span>
                                                <div class="tooltip">${slot.status eq 'AVAILABLE' ? 'Click to Book' :
                                                    (slot.status eq 'RESERVED' ? 'Reserved' : 'In Use')}</div>
                                            </div>
                                        </c:if>
                                    </c:forEach>
                                </div>
                            </c:forEach>
                        </div>
                    </c:forEach>
                </div>
            </section>

            <!-- Wall of Love Section -->
            <section class="reviews-section">
                <div class="section-header">
                    <span class="about-pill">Testimonials</span>
                    <h2>Wall of Love.</h2>
                    <p>Real experiences from our daily parkers at Nexus Grand.</p>
                </div>
                
                <div class="masonry-grid">
                    <c:choose>
                        <c:when test="${not empty topReviews}">
                            <c:forEach var="review" items="${topReviews}">
                                <div class="review-card">
                                    <div class="reviewer-info">
                                        <div class="reviewer-avatar">
                                            ${review.user.name.substring(0,1)}
                                        </div>
                                        <div class="reviewer-details">
                                            <h4>${review.user.name}</h4>
                                            <div class="verified-badge">
                                                <i class="fa-solid fa-circle-check"></i> Verified Parker
                                            </div>
                                        </div>
                                    </div>
                                    <div class="stars">
                                        <c:forEach begin="1" end="${review.rating}">
                                            <i class="fa-solid fa-star"></i>
                                        </c:forEach>
                                    </div>
                                    <p class="review-comment">"${review.comment}"</p>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <%-- Fallback static reviews if model is empty --%>
                            <div class="review-card">
                                <div class="reviewer-info">
                                    <div class="reviewer-avatar">R</div>
                                    <div class="reviewer-details">
                                        <h4>Rahul K.</h4>
                                        <div class="verified-badge"><i class="fa-solid fa-circle-check"></i> Verified Parker</div>
                                    </div>
                                </div>
                                <div class="stars"><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i></div>
                                <p class="review-comment">"Best parking experience in Velachery! The map is super accurate and saved me so much time."</p>
                            </div>
                            <div class="review-card">
                                <div class="reviewer-info">
                                    <div class="reviewer-avatar">A</div>
                                    <div class="reviewer-details">
                                        <h4>Anita S.</h4>
                                        <div class="verified-badge"><i class="fa-solid fa-circle-check"></i> Verified Parker</div>
                                    </div>
                                </div>
                                <div class="stars"><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i></div>
                                <p class="review-comment">"I love how I can book my favorite spot near the lift. Highly recommended for weekend shoppers!"</p>
                            </div>
                            <div class="review-card">
                                <div class="reviewer-info">
                                    <div class="reviewer-avatar">V</div>
                                    <div class="reviewer-details">
                                        <h4>Vijay V.</h4>
                                        <div class="verified-badge"><i class="fa-solid fa-circle-check"></i> Verified Parker</div>
                                    </div>
                                </div>
                                <div class="stars"><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star"></i><i class="fa-solid fa-star-regular"></i></div>
                                <p class="review-comment">"The digital wallet and QR entry are seamless. Finally, a mall that gets tech right!"</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </section>


            <section class="about-section reveal" id="about">
                <div class="about-image">
                    <div class="about-card-feature">
                        <img src="/images/login-car.png" alt="Parking Management">
                        <div class="about-card-content">
                            <h3 style="font-size: 28px; margin-bottom: 15px;">Robust Infrastructure</h3>
                            <p style="color: var(--text-secondary); font-size: 15px;">Powered by Spring Boot and low-latency
                                digital maps, ensuring high-speed slot updates for Nexus Grand Mall operations.</p>
                        </div>
                    </div>
                </div>
                <div class="about-content">
                    <span class="about-pill">Our Vision</span>
                    <h2>Redefining Mall Logistics in Chennai.</h2>
                    <p>Parkware is not just a booking app; it's an intelligent ecosystem designed specifically for the
                        high-density traffic of Velachery. We bridge the gap between shoppers and available space.</p>
                    <ul class="about-list">
                        <li><i class="fa-solid fa-circle-check"></i> Real-time IoT sensor integration readiness.</li>
                        <li><i class="fa-solid fa-circle-check"></i> 30% reduction in average cruising time.</li>
                        <li><i class="fa-solid fa-circle-check"></i> Automated billing with zero manual intervention.
                        </li>
                    </ul>
                </div>
            </section>





            <section class="faq-section reveal" id="faq">
                <div class="section-header">
                    <span class="about-pill">Help Center</span>
                    <h2>Common Questions</h2>
                    <p>Everything you need to know about the Parkware experience at Nexus Grand.</p>
                </div>

                <div class="faq-container">
                    <div class="faq-item">
                        <div class="faq-question">
                            What if I stay longer than my booked time?
                            <i class="fa-solid fa-chevron-down"></i>
                        </div>
                        <div class="faq-answer">
                            No problem! You can easily extend your booking from your user dashboard if the slot hasn't
                            been booked by someone else. Otherwise, standard overstay rates will apply automatically
                            from your wallet balance.
                        </div>
                    </div>

                    <div class="faq-item">
                        <div class="faq-question">
                            Is my car insured while parked?
                            <i class="fa-solid fa-chevron-down"></i>
                        </div>
                        <div class="faq-answer">
                            While our facility is equipped with 24/7 CCTV surveillance and security staff, Parkware is a
                            slot booking platform. We recommend not leaving valuables in your vehicle, as parking is at
                            the owner's risk according to mall policies.
                        </div>
                    </div>

                    <div class="faq-item">
                        <div class="faq-question">
                            Can I cancel my booking for a refund?
                            <i class="fa-solid fa-chevron-down"></i>
                        </div>
                        <div class="faq-answer">
                            Yes, you can cancel up to 30 minutes before your start time for a full refund to your
                            wallet. Cancellations made within 30 minutes of the start time may be subject to a small
                            processing fee.
                        </div>
                    </div>

                    <div class="faq-item">
                        <div class="faq-question">
                            Do you have parking for motorcycles?
                            <i class="fa-solid fa-chevron-down"></i>
                        </div>
                        <div class="faq-answer">
                            Absolutely! Parkware offers dedicated zones for both four-wheelers and two-wheelers. Simply 
                            select your vehicle type during the booking process to see available spots in real-time.
                        </div>
                    </div>

                    <div class="faq-item">
                        <div class="faq-question">
                            How do I sign up or register?
                            <i class="fa-solid fa-chevron-down"></i>
                        </div>
                        <div class="faq-answer">
                            Click the "Get Started" or "Register" button on the navigation bar, enter your name, email, 
                            and contact details. You'll be ready to book a slot in less than 60 seconds!
                        </div>
                    </div>

                    <div class="faq-item">
                        <div class="faq-question">
                            Is there a mobile app available?
                            <i class="fa-solid fa-chevron-down"></i>
                        </div>
                        <div class="faq-answer">
                            Parkware is a Progressive Web App (PWA). You don't need to download anything from the Play 
                            Store - simply visit our website on your mobile browser and add it to your home screen for 
                            a native app experience.
                        </div>
                    </div>

                    <div class="faq-item">
                        <div class="faq-question">
                            Do you support electric vehicle (EV) charging?
                            <i class="fa-solid fa-chevron-down"></i>
                        </div>
                        <div class="faq-answer">
                            Yes! We have dedicated EV charging stations in Zone A of the Ground Floor. You can filter 
                            for "EV Enabled" slots during the booking process to ensure your vehicle stays charged.
                        </div>
                    </div>

                    <div class="faq-item">
                        <div class="faq-question">
                            What if I forget which slot I booked?
                            <i class="fa-solid fa-chevron-down"></i>
                        </div>
                        <div class="faq-answer">
                            No stress! Your active booking details, including the floor, zone, and slot number, are 
                            always prominently displayed at the top of your dashboard for quick reference.
                        </div>
                    </div>

                    <div class="faq-item">
                        <div class="faq-question">
                            Are there any hidden charges or fees?
                            <i class="fa-solid fa-chevron-down"></i>
                        </div>
                        <div class="faq-answer">
                            Absolutely not. The price you see on the fee estimator is exactly what you pay. All 
                            applicable taxes and mall surcharges are included in the upfront booking cost.
                        </div>
                    </div>
                </div>
            </section>

            <footer>
                <div class="footer-grid">
                    <div class="footer-brand">
                        <a href="/" class="logo-container" style="filter: brightness(0) invert(1);">
                            <div class="logo-icon"><i class="fa-solid fa-cube"></i></div>
                            <span class="logo-text">PARKWARE</span>
                        </a>
                        <p>The next generation of smart parking infrastructure for India's leading shopping destinations.</p>
                        <div class="social-links">
                            <a href="#" class="social-link"><i class="fa-brands fa-x-twitter"></i></a>
                            <a href="#" class="social-link"><i class="fa-brands fa-facebook-f"></i></a>
                            <a href="#" class="social-link"><i class="fa-brands fa-instagram"></i></a>
                            <a href="#" class="social-link"><i class="fa-brands fa-linkedin-in"></i></a>
                        </div>
                    </div>
                    <div class="footer-links">
                        <h4>System</h4>
                        <ul>
                            <li><a href="javascript:void(0)" onclick="showRoleInfo('user')">User Workflow</a></li>
                            <li><a href="javascript:void(0)" onclick="showRoleInfo('operator')">Operator Duties</a></li>
                            <li><a href="javascript:void(0)" onclick="showRoleInfo('admin')">Admin Controls</a></li>
                        </ul>
                    </div>
                    <div class="footer-links">
                        <h4>Locations</h4>
                        <ul>
                            <li><a href="#">Nexus Chennai</a></li>
                            <li><a href="#">VR Mall Chennai</a></li>
                            <li><a href="#">Express Avenue</a></li>
                        </ul>
                    </div>
                    <div class="footer-links" style="grid-column: span 2;">
                        <h4>Stay Updated</h4>
                        <p style="font-size: 14px; color: var(--text-secondary); margin-bottom: 20px;">Join our newsletter for the latest parking deals and mall events.</p>
                        <form class="newsletter-form">
                            <input type="email" placeholder="Enter your email" class="news-input">
                            <button type="button" class="news-btn">Subscribe</button>
                        </form>
                    </div>
                </div>
                <div class="footer-bottom">
                    <span>&copy; 2024 Parkware Systems Inc. Built for Nexus Grand Mall.</span>
                    <span>Made with pride in Chennai</span>
                </div>
            </footer>

            <!-- Role Info Modal -->
            <div class="role-modal" id="roleModal">
                <div class="role-card">
                    <div class="close-role" onclick="closeRoleModal()">&times;</div>
                    <div id="roleContent">
                        <!-- Dynamic Content -->
                    </div>
                </div>
            </div>

            <script>
                const roleData = {
                    user: {
                        icon: 'fa-user-gear',
                        title: 'User Workflow',
                        desc: 'How residents and visitors use Parkware.',
                        steps: [
                            { t: 'Smart Discovery', d: 'Search for available slots across different floors and zones in real-time.' },
                            { t: 'Instant Booking', d: 'Secure your spot using the integrated digital wallet with one-click payment.' },
                            { t: 'Live Navigation', d: 'Get visual directions to your specific slot via the "Find My Car/Bike" dashboard feature.' },
                            { t: 'Frictionless Exit', d: 'Automated status updates ensure a quick exit without physical tickets.' }
                        ],
                        link: '/auth/register',
                        btnText: 'Create User Account'
                    },
                    operator: {
                        icon: 'fa-user-shield',
                        title: 'Operator Duties',
                        desc: 'Managing daily ground operations at Nexus Grand.',
                        steps: [
                            { t: 'Arrival Verification', d: 'Confirm vehicle plate numbers against active digital bookings.' },
                            { t: 'Slot Monitoring', d: 'Supervise occupancy status and assist users with physical parking challenges.' },
                            { t: 'Gate Management', d: 'Control entry/exit points and handle emergency manual overrides.' },
                            { t: 'Data Logging', d: 'Maintain logs of all physical entries to ensure high-security standards.' }
                        ],
                        link: '/auth/login',
                        btnText: 'Operator Login'
                    },
                    admin: {
                        icon: 'fa-user-tie',
                        title: 'Admin Controls',
                        desc: 'Master configuration and system analytics.',
                        steps: [
                            { t: 'System Analytics', d: 'View comprehensive revenue reports and peak-hour traffic patterns.' },
                            { t: 'User Management', d: 'Assign permissions to operators and manage global user policies.' },
                            { t: 'Map Configuration', d: 'Update slot counts, rates, and zone layouts instantly on the live map.' },
                            { t: 'Financial Audits', d: 'Track every transaction from the dedicated financial transparency dashboard.' }
                        ],
                        link: '/auth/login',
                        btnText: 'System Admin Access'
                    }
                };

                function showRoleInfo(role) {
                    const data = roleData[role];
                    let stepsHtml = '';
                    data.steps.forEach((s, i) => {
                        stepsHtml += '<div class="role-step">' +
                            '<div class="step-icon">0' + (i + 1) + '</div>' +
                            '<div class="step-info">' +
                            '<h4>' + s.t + '</h4>' +
                            '<p>' + s.d + '</p>' +
                            '</div>' +
                            '</div>';
                    });

                    const content = '<div class="role-header">' +
                        '<i class="fa-solid ' + data.icon + '"></i>' +
                        '<h2>' + data.title + '</h2>' +
                        '<p>' + data.desc + '</p>' +
                        '</div>' +
                        '<div class="role-steps">' +
                        stepsHtml +
                        '</div>' +
                        '<div class="role-btn-wrap">' +
                        '<a href="' + data.link + '" class="btn-primary" style="padding: 14px 30px;">' + data.btnText + '</a>' +
                        '<a href="javascript:void(0)" onclick="closeRoleModal()" class="btn-secondary" style="padding: 14px 30px;">Close</a>' +
                        '</div>';

                    document.getElementById('roleContent').innerHTML = content;
                    document.getElementById('roleModal').classList.add('active');
                    document.body.style.overflow = 'hidden';
                }

                function closeRoleModal() {
                    document.getElementById('roleModal').classList.remove('active');
                    document.body.style.overflow = 'auto';
                }

                const vehicleSelect = document.getElementById('vehicleType');
                const durationInput = document.getElementById('duration');
                const feeDisplay = document.getElementById('estimatedFee');

                function calculateFee() {
                    const rate = parseFloat(vehicleSelect.value);
                    let duration = parseInt(durationInput.value);

                    if (isNaN(duration) || duration < 1) duration = 1;
                    if (duration > 24) duration = 24;

                    const total = rate * duration;
                    feeDisplay.innerText = total;
                }

                vehicleSelect.addEventListener('change', calculateFee);
                durationInput.addEventListener('input', calculateFee);

                // Live Polling Script
                function showFloor(floorName) {
                    // Update buttons
                    document.querySelectorAll('.floor-btn').forEach(btn => {
                        btn.classList.toggle('active', btn.innerText === floorName);
                    });
                    // Update sections
                    document.querySelectorAll('.floor-section').forEach(section => {
                        section.classList.toggle('active', section.id === 'floor-' + floorName);
                    });
                }

                // Live Polling Script
                async function updateLiveSlots() {
                    try {
                        const response = await fetch('/api/live-slots');
                        const slots = await response.json();

                        // Create a map of floor+zone to empty grids
                        const grids = {};

                        slots.forEach(slot => {
                            const gridId = `grid-\${slot.floor}-\${slot.zone}`;
                            if (!grids[gridId]) grids[gridId] = [];

                            grids[gridId].push(`
                                <div class="slot-box \${slot.status !== 'AVAILABLE' ? (slot.status === 'RESERVED' ? 'reserved' : 'occupied') : ''}"
                                     onclick="window.location.href='/auth/login'">
                                    <h4>\${slot.number}</h4>
                                    <span style="display: block; margin-top: 5px; font-size: 10px;">\${slot.status === 'AVAILABLE' ? slot.type : slot.status}</span>
                                    <div class="tooltip">\${slot.status === 'AVAILABLE' ? 'Click to Book' : (slot.status === 'RESERVED' ? 'Reserved' : 'In Use')}</div>
                                </div>
                            `);
                        });

                        // Update all grids in the DOM
                        for (const [id, htmlArray] of Object.entries(grids)) {
                            const element = document.getElementById(id);
                            if (element) {
                                element.innerHTML = htmlArray.join('');
                            }
                        }
                    } catch (error) {
                        console.error('Failed to update live slots:', error);
                    }
                }

                setInterval(updateLiveSlots, 10000); // Poll every 10 seconds

                // Hero Slider Logic
                let currentSlide = 0;
                const heroSlides = document.querySelectorAll('.slide');
                const heroDots = document.querySelectorAll('.dot');
                let slideInterval;

                function showSlide(n) {
                    if (heroSlides.length === 0) return;
                    heroSlides.forEach(s => s.classList.remove('active'));
                    heroDots.forEach(d => d.classList.remove('active'));

                    currentSlide = (n + heroSlides.length) % heroSlides.length;
                    heroSlides[currentSlide].classList.add('active');
                    if (heroDots[currentSlide]) heroDots[currentSlide].classList.add('active');
                }

                function nextSlide() {
                    showSlide(currentSlide + 1);
                }

                function goToSlide(n) {
                    clearInterval(slideInterval);
                    showSlide(n);
                    startInterval();
                }

                function startInterval() {
                    slideInterval = setInterval(nextSlide, 5000); // Change every 5 seconds
                }

                // Triple Layer Background Slider Logic
                const bgImages = [
                    'https://images.unsplash.com/photo-1542281286-9e0a16bb7366?q=80&w=1920&auto=format&fit=crop',
                    'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?q=80&w=1920&auto=format&fit=crop',
                    'https://images.unsplash.com/photo-1558981403-c5f9899a28bc?q=80&w=1920&auto=format&fit=crop',
                    'https://images.unsplash.com/photo-1506521781263-d8422e82f27a?q=80&w=1920&auto=format&fit=crop',
                    'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?q=80&w=1920&auto=format&fit=crop',
                    'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?q=80&w=1920&auto=format&fit=crop'
                ];

                let bgIdx = 0;
                const l1 = document.getElementById('layer-1');
                const l2 = document.getElementById('layer-2');
                const l3 = document.getElementById('layer-3');

                function updateBackground() {
                    bgIdx = (bgIdx + 1) % bgImages.length;
                    
                    // Triple Layer Sequence (High Speed Glitch)
                    l1.style.backgroundImage = `url(\${bgImages[bgIdx]})`;
                    
                    setTimeout(() => {
                        l2.style.backgroundImage = `url(\${bgImages[bgIdx]})`;
                    }, 100);
                    
                    setTimeout(() => {
                        l3.style.backgroundImage = `url(\${bgImages[bgIdx]})`;
                    }, 200);
                }

                // Initial load
                l1.style.backgroundImage = `url(\${bgImages[0]})`;
                l2.style.backgroundImage = `url(\${bgImages[0]})`;
                l3.style.backgroundImage = `url(\${bgImages[0]})`;

                // Set interval to 2900ms (0.9s change + 2s pause)
                setInterval(updateBackground, 2900); 

                window.addEventListener('load', startInterval);

                // Preloader Logic
                window.addEventListener('load', () => {
                    setTimeout(() => {
                        const preloader = document.getElementById('preloader');
                        if(preloader) {
                            preloader.style.opacity = '0';
                            setTimeout(() => {
                                preloader.style.display = 'none';
                            }, 1000);
                        }
                    }, 1500); // 1.5 second pause
                });

                // Scroll Reveal Logic
                function reveal() {
                    const reveals = document.querySelectorAll(".reveal");
                    for (let i = 0; i < reveals.length; i++) {
                        let windowHeight = window.innerHeight;
                        let elementTop = reveals[i].getBoundingClientRect().top;
                        let elementVisible = 100;
                        if (elementTop < windowHeight - elementVisible) {
                            reveals[i].classList.add("active");
                        }
                    }
                }
                window.addEventListener("scroll", reveal);
                window.addEventListener("load", reveal);

                // FAQ Accordion
                document.querySelectorAll('.faq-question').forEach(q => {
                    q.addEventListener('click', () => {
                        const item = q.parentElement;
                        const wasActive = item.classList.contains('active');

                        // Close all others
                        document.querySelectorAll('.faq-item').forEach(i => i.classList.remove('active'));

                        // Toggle current
                        if (!wasActive) item.classList.add('active');
                    });
                });
            </script>


        </body>

        </html>