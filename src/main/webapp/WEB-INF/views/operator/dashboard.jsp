<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Operator Dashboard | Parkware</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@500;600;700;800&family=Plus+Jakarta+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-teal: #2dd4bf;
            --secondary-teal: #0f766e;
            --text-main: #f8fafc;
            --text-secondary: #94a3b8;
            --bg-dark: #020617;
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
            background: linear-gradient(135deg, var(--primary-teal) 0%, var(--secondary-teal) 100%);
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
            color: var(--primary-teal);
        }

        .container {
            padding: 80px 8%;
            max-width: 1200px;
            margin: 0 auto;
        }

        .welcome-header {
            margin-bottom: 50px;
        }

        .welcome-header h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 36px;
            margin-bottom: 10px;
        }

        .welcome-header p {
            color: var(--text-secondary);
            font-size: 18px;
        }

        .action-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
        }

        .action-card {
            background: var(--bg-card);
            backdrop-filter: blur(20px);
            border: var(--border-glow);
            padding: 40px;
            border-radius: 24px;
            text-decoration: none;
            color: var(--white);
            transition: var(--transition);
            display: flex;
            flex-direction: column;
            gap: 20px;
            position: relative;
            overflow: hidden;
        }

        .action-card:hover {
            transform: translateY(-10px);
            border-color: var(--primary-teal);
            box-shadow: var(--neon-glow);
        }

        .action-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(45, 212, 191, 0.1) 0%, transparent 100%);
            opacity: 0;
            transition: var(--transition);
        }

        .action-card:hover::before {
            opacity: 1;
        }

        .card-icon {
            width: 60px;
            height: 60px;
            background: rgba(45, 212, 191, 0.1);
            color: var(--primary-teal);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .action-card h3 {
            font-family: 'Outfit', sans-serif;
            font-size: 22px;
        }

        .action-card p {
            color: var(--text-secondary);
            font-size: 14px;
        }

        .status-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            padding: 5px 12px;
            background: rgba(16, 185, 129, 0.1);
            color: #10b981;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 800;
            text-transform: uppercase;
        }

        /* --- Arrivals Feed --- */
        .arrivals-section {
            margin-top: 60px;
        }

        .arrivals-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .live-indicator {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            font-weight: 700;
            color: var(--primary-teal);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .pulse-dot {
            width: 8px;
            height: 8px;
            background: var(--primary-teal);
            border-radius: 50%;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); opacity: 1; box-shadow: 0 0 0 0 rgba(45, 212, 191, 0.7); }
            70% { transform: scale(1.1); opacity: 0.3; box-shadow: 0 0 0 10px rgba(45, 212, 191, 0); }
            100% { transform: scale(1); opacity: 1; box-shadow: 0 0 0 0 rgba(45, 212, 191, 0); }
        }

        .arrivals-table-wrap {
            background: var(--bg-card);
            border: var(--border-glow);
            border-radius: 20px;
            overflow: hidden;
            backdrop-filter: blur(20px);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        th {
            background: rgba(45, 212, 191, 0.05);
            padding: 20px;
            font-size: 13px;
            font-weight: 700;
            color: var(--text-secondary);
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
        }

        td {
            padding: 20px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.03);
            font-size: 15px;
            color: var(--text-main);
        }

        tr:last-child td { border: none; }

        .tag {
            padding: 4px 10px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
        }

        .tag-pending { background: rgba(245, 158, 11, 0.1); color: #f59e0b; }
        .tag-active { background: rgba(16, 185, 129, 0.1); color: #10b981; }

        .code-pill {
            background: rgba(255, 255, 255, 0.05);
            padding: 6px 12px;
            border-radius: 8px;
            font-family: 'Outfit', sans-serif;
            font-weight: 700;
            color: var(--primary-teal);
            border: 1px solid rgba(45, 212, 191, 0.2);
        }

        .tag-completed { background: rgba(16, 185, 129, 0.2); color: #10b981; border: 1px solid rgba(16, 185, 129, 0.3); }
    </style>
</head>

<body>
    <nav>
        <a href="/operator/dashboard" class="logo-container">
            <div class="logo-icon"><i class="fa-solid fa-bolt"></i></div>
            <div class="logo-text">PARKWARE</div>
        </a>
        <div class="nav-links">
            <a href="/operator/dashboard" class="active">Dashboard</a>
            <a href="/operator/checkin">Check-In</a>
            <a href="/operator/checkout">Check-Out</a>
            <a href="/operator/slotmap">Slot Map</a>
            <a href="/operator/profile">Profile</a>
            <a href="/auth/logout" style="color: #f43f5e;"><i class="fa-solid fa-power-off"></i> Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="welcome-header">
            <h2>Welcome back, ${user.name}</h2>
            <p>Nexus Grand Mall Operation System is ready.</p>
        </div>

        <div class="action-grid">
            <a href="/operator/checkin" class="action-card">
                <div class="status-badge">Fast Scan</div>
                <div class="card-icon"><i class="fa-solid fa-right-to-bracket"></i></div>
                <h3>Vehicle Entry</h3>
                <p>Validate booking codes and allow vehicles into assigned slots.</p>
            </a>

            <a href="/operator/checkout" class="action-card">
                <div class="status-badge">Quick Exit</div>
                <div class="card-icon"><i class="fa-solid fa-right-from-bracket"></i></div>
                <h3>Vehicle Exit</h3>
                <p>Process final payments and release slots for new customers.</p>
            </a>

            <a href="/operator/slotmap" class="action-card">
                <div class="card-icon"><i class="fa-solid fa-map-location-dot"></i></div>
                <h3>Live Map</h3>
                <p>Real-time visual monitoring of all floors and occupancy statuses.</p>
            </a>

            <a href="/operator/profile" class="action-card">
                <div class="card-icon"><i class="fa-solid fa-user-gear"></i></div>
                <h3>My Profile</h3>
                <p>Manage your account settings, credentials, and shift info.</p>
            </a>
        </div>

        <!-- Arrivals Feed Section -->
        <div class="arrivals-section">
            <div class="arrivals-header">
                <h3>Incoming Arrivals</h3>
                <div class="live-indicator">
                    <div class="pulse-dot"></div>
                    Live Update
                </div>
            </div>

            <div class="arrivals-table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>User</th>
                            <th>Vehicle</th>
                            <th>Booking ID</th>
                            <th>Slot</th>
                            <th>Scheduled Time</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody id="arrivals-body">
                        <c:forEach items="${recentBookings}" var="b">
                            <tr>
                                <td>
                                    <div style="font-weight: 700;">${b.userName}</div>
                                </td>
                                <td>
                                    <div style="font-family: 'Outfit';">${b.plateNumber}</div>
                                    <small style="color: var(--text-secondary);">${b.vehicleType}</small>
                                </td>
                                <td><span class="code-pill">${b.bookingCode}</span></td>
                                <td>
                                    <div style="color: var(--primary-teal); font-weight: 700;">${b.slotNumber}</div>
                                    <small style="color: var(--text-secondary);">${b.floorName}</small>
                                </td>
                                <td>${b.startTime}</td>
                                <td>
                                    <span class="tag ${b.status == 'PENDING' ? 'tag-pending' : 'tag-active'}">
                                        ${b.status}
                                    </span>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty recentBookings}">
                            <tr>
                                <td colspan="6" style="text-align: center; color: var(--text-secondary); padding: 40px;">
                                    <i class="fa-solid fa-info-circle"></i> No active or pending bookings at the moment.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- History Section -->
        <div class="arrivals-section" style="margin-top: 80px;">
            <div class="arrivals-header">
                <h3>Recent Checkout History</h3>
                <div style="font-size: 12px; font-weight: 700; color: var(--text-secondary); text-transform: uppercase;">Last 10 Sessions</div>
            </div>

            <div class="arrivals-table-wrap" style="background: rgba(15, 23, 42, 0.4); border-color: rgba(255,255,255,0.05);">
                <table>
                    <thead>
                        <tr>
                            <th>User</th>
                            <th>Vehicle</th>
                            <th>Booking ID</th>
                            <th>Actual Duration</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody id="history-body">
                        <c:forEach items="${completedBookings}" var="b">
                            <tr>
                                <td><div style="font-weight: 700;">${b.userName}</div></td>
                                <td>
                                    <div style="font-family: 'Outfit';">${b.plateNumber}</div>
                                </td>
                                <td><span class="code-pill" style="border-color: rgba(255,255,255,0.1); color: var(--text-secondary);">${b.bookingCode}</span></td>
                                <td>
                                    <div style="font-size: 13px;">${b.actualEntry}</div>
                                    <div style="font-size: 13px; color: var(--text-secondary);"><i class="fa-solid fa-arrow-right"></i> ${b.actualExit}</div>
                                </td>
                                <td>
                                    <div style="font-weight: 800; color: #10b981;">Rs ${b.amount}</div>
                                    <small style="color: var(--text-secondary);">${b.paymentMethod}</small>
                                </td>
                                <td><span class="tag tag-completed">${b.status}</span></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty completedBookings}">
                            <tr>
                                <td colspan="6" style="text-align: center; color: var(--text-secondary); padding: 40px;">
                                    <i class="fa-solid fa-clock-rotate-left"></i> No checkout history yet.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script>
        async function updateArrivals() {
            try {
                const response = await fetch('/operator/api/arrivals');
                const data = await response.json();
                const tbody = document.getElementById('arrivals-body');
                
                if (data.length === 0) {
                    tbody.innerHTML = `
                        <tr>
                            <td colspan="6" style="text-align: center; color: var(--text-secondary); padding: 40px;">
                                <i class="fa-solid fa-info-circle"></i> No active or pending bookings at the moment.
                            </td>
                        </tr>
                    `;
                    return;
                }

                let html = '';
                data.forEach(b => {
                    html += `
                        <tr>
                            <td><div style="font-weight: 700;">\${b.userName}</div></td>
                            <td>
                                <div style="font-family: 'Outfit';">\${b.plateNumber}</div>
                                <small style="color: var(--text-secondary);">\${b.vehicleType}</small>
                            </td>
                            <td><span class="code-pill">\${b.bookingCode}</span></td>
                            <td>
                                <div style="color: var(--primary-teal); font-weight: 700;">\${b.slotNumber}</div>
                                <small style="color: var(--text-secondary);">\${b.floorName}</small>
                            </td>
                            <td>\${b.startTime}</td>
                            <td>
                                <span class="tag \${b.status === 'PENDING' ? 'tag-pending' : 'tag-active'}">
                                    \${b.status}
                                </span>
                            </td>
                        </tr>
                    `;
                });
                tbody.innerHTML = html;
            } catch (err) {
                console.error('Failed to fetch arrivals:', err);
            }
        }

        // Poll every 10 seconds
        setInterval(updateArrivals, 10000);

        async function updateHistory() {
            try {
                const response = await fetch('/operator/api/history');
                const data = await response.json();
                const tbody = document.getElementById('history-body');
                
                if (data.length === 0) return;

                let html = '';
                data.forEach(b => {
                    html += `
                        <tr>
                            <td><div style="font-weight: 700;">\${b.userName}</div></td>
                            <td><div style="font-family: 'Outfit';">\${b.plateNumber}</div></td>
                            <td><span class="code-pill" style="border-color: rgba(255,255,255,0.1); color: var(--text-secondary);">\${b.bookingCode}</span></td>
                            <td>
                                <div style="font-size: 13px;">\${b.actualEntry}</div>
                                <div style="font-size: 13px; color: var(--text-secondary);"><i class="fa-solid fa-arrow-right"></i> \${b.actualExit}</div>
                            </td>
                            <td>
                                <div style="font-weight: 800; color: #10b981;">Rs \${b.amount}</div>
                                <small style="color: var(--text-secondary);">\${b.paymentMethod}</small>
                            </td>
                            <td><span class="tag tag-completed">\${b.status}</span></td>
                        </tr>
                    `;
                });
                tbody.innerHTML = html;
            } catch (err) {
                console.error('Failed to fetch history:', err);
            }
        }

        // Poll every 30 seconds for history
        setInterval(updateHistory, 30000);
    </script>
</body>

        </html>