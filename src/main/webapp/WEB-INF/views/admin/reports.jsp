<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Reports & Analytics</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        body {
            background-color: #0d1b2a;
            color: #e0e1dd;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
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

        .report-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }

        .chart-card {
            background-color: #1b263b;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid #415a77;
            box-shadow: 0 4px 15px rgba(0,0,0,0.3);
        }

        .chart-card h2 {
            margin-top: 0;
            color: #a8dadc;
            font-size: 1.2rem;
            border-bottom: 1px solid #415a77;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }

        .actions {
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
        }

        .btn {
            background-color: #e63946;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            font-weight: bold;
            display: inline-block;
        }

        .btn:hover {
            background-color: #d62d3a;
        }

        .btn-secondary {
            background-color: #457b9d;
        }

        .btn-secondary:hover {
            background-color: #1d3557;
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
        <div class="actions">
            <a href="/admin/reports/export" class="btn">Export CSV Report</a>
            <button onclick="window.print()" class="btn btn-secondary">Print PDF</button>
        </div>

        <div class="report-grid">
            <div class="chart-card">
                <h2>Revenue Trend (Daily)</h2>
                <canvas id="revenueChart"></canvas>
            </div>
            
            <div class="chart-card">
                <h2>User Growth</h2>
                <canvas id="userGrowthChart"></canvas>
            </div>

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-datalabels@2.0.0"></script>
    <script>
        // Register the plugin globally
        Chart.register(ChartDataLabels);

        // Data from Controller
        const revenueLabels = [<c:forEach items="${revenueData}" var="row">'${row[0]}',</c:forEach>];
        const revenueValues = [<c:forEach items="${revenueData}" var="row">${row[1]},</c:forEach>];

        const userLabels = [<c:forEach items="${userGrowthData}" var="row">'${row[0]}',</c:forEach>];
        const userValues = [<c:forEach items="${userGrowthData}" var="row">${row[1]},</c:forEach>];


        // Revenue Chart
        new Chart(document.getElementById('revenueChart'), {
            type: 'line',
            data: {
                labels: revenueLabels,
                datasets: [{
                    label: 'Revenue (₹)',
                    data: revenueValues,
                    borderColor: '#e63946',
                    backgroundColor: 'rgba(230, 57, 70, 0.1)',
                    borderWidth: 3,
                    fill: true,
                    tension: 0.4
                }]
            },
            options: { 
                responsive: true, 
                plugins: { datalabels: { display: false } },
                scales: { y: { beginAtZero: true, grid: { color: '#415a77' } }, x: { grid: { color: '#415a77' } } } 
            }
        });

        // User Growth Chart
        new Chart(document.getElementById('userGrowthChart'), {
            type: 'bar',
            data: {
                labels: userLabels,
                datasets: [{
                    label: 'New Users',
                    data: userValues,
                    backgroundColor: '#2a9d8f'
                }]
            },
            options: { 
                responsive: true, 
                plugins: { datalabels: { display: false } },
                scales: { y: { beginAtZero: true, grid: { color: '#415a77' } } } 
            }
        });

    </script>
</body>
</html>
