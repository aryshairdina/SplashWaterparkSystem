<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Staff Dashboard</title>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        /* General Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Arial', sans-serif;
            background: #f4f4f9; /* Soft light gray background */
            color: #333; /* Default text color */
        }

        /* Header Section */
        .header {
            background-color: #0077be; /* Waterpark blue */
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 30px;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 1000;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .header h1 {
            font-size: 1.5rem;
            font-weight: bold;
            text-transform: uppercase;
        }
        
        /* Hero Section */
        .hero {
            background: url('images/waterpark-background.png') no-repeat center center/cover;
            padding: 60px 30px;
            color: white;
            text-align: center;
            position: relative;
        }

        .hero::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 123, 255, 0.3);
            z-index: -1;
        }

        .hero h2 {
            font-family: 'Georgia', serif;
            font-size: 2.5rem;
            margin: 0;
            font-weight: 600;
        }

        .hero p {
            font-family: 'Pacifico', cursive;
            font-size: 1.2rem;
            margin: 10px 0 20px;
        }

        .logout-btn {
            width: 40px;
            height: 40px;
            background: url('images/logout-icon.png') no-repeat center center; /* Replace with your logout icon */
            background-size: cover;
            border-radius: 50%;
            cursor: pointer;
            text-decoration: none;
        }

        .logout-btn:hover {
            opacity: 0.8;
        }

        /* Dashboard Container */
        .dashboard-container {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
            padding: 100px 20px; /* Avoid header overlap */
            margin-top: 80px; /* Adjust margin to match header height */
        }

        /* Button Cards */
        .button-card {
            width: 250px;
            height: 150px;
            background: linear-gradient(to right, #0077be, #00c6ff); /* Business-themed gradient */
            border-radius: 12px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            color: white;
            font-weight: bold;
            text-transform: uppercase;
            font-size: 1.1rem;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .button-card:hover {
            transform: scale(1.05);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.25);
        }

        .button-card a {
            text-decoration: none;
            color: white;
            display: block;
            width: 100%;
            height: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
        }
    </style>
</head>
<body>
    <!-- Header Section -->
    <div class="header">
        <h1>Welcome, ${currentStaff}</h1>
        <a href="logout.jsp" class="logout-btn"></a>
    </div><br><br><br>
        
        <!-- Hero Section -->
    <div class="hero">
        <h2>Splash Horizon Waterpark!</h2>
    </div>

    <!-- Dashboard Container -->
    <div class="dashboard-container">
        <div class="button-card">
            <a href="StaffServlet?action=viewBookings">View All Bookings</a>
        </div>
        <div class="button-card">
            <a href="StaffServlet?action=viewTickets">View All Tickets</a>
        </div>
        <div class="button-card">
            <a href="StaffServlet?action=viewAllStaffLogs">View Staff Logs</a>
        </div>
        <div class="button-card">
            <a href="StaffServlet?action=listStaff">Manage Staff</a>
        </div>
        <div class="button-card">
            <a href="StaffServlet?action=listActivities">Manage Activities</a>
        </div>
        <div class="button-card">
            <a href="report.jsp">View Reports</a>
        </div>
    </div>
</body>
</html>
