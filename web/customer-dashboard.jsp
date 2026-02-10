<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Dashboard</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        /* General Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
            height: 100%; /* Ensure the height spans the full viewport */
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f3f6fd;
            display: flex;
            flex-direction: column;
        }

        /* Header Section */
        .header {
            background: rgba(0, 119, 190, 0.8);
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .header h1 {
            font-family: 'Pacifico', cursive;
            color: white;
            margin: 0;
            font-size: 1.8rem;
            font-weight: 600;
        }
        
        h1 {
            font-family: 'Pacifico', cursive;
            color: #007BFF;
            text-align: center;
            font-size: 1.8rem;
            font-weight: 600;
        }

        .header a.logout-btn {
            background-color: #FFAA00;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 5px;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }

        .header a.logout-btn:hover {
            background-color: #e69900;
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

        .hero a.btn-primary {
            background: #0056b3;
            color: white;
            text-decoration: none;
            padding: 15px 30px;
            border-radius: 8px;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }

        .hero a.btn-primary:hover {
            background: #003f82;
        }

        /* Main Content Section */
        .main-content {
            flex: 1; /* Make this section grow to take available space */
        }

        .actions {
            display: flex;
            overflow-x: auto; /* Allow horizontal scrolling */
            gap: 20px;
            padding: 40px 30px;
            max-width: 100%;
        }

        .actions::-webkit-scrollbar {
            height: 8px;
        }

        .actions::-webkit-scrollbar-thumb {
            /*background: #007BFF;*/
            border-radius: 4px;
        }

        .actions::-webkit-scrollbar-track {
            background: #f3f6fd;
        }

        .action-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            min-width: 250px; /* Set a fixed width */
            flex-shrink: 0; /* Prevent cards from shrinking */
        }

        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.2);
        }

        .action-card h3 {
            font-size: 1.2rem;
            font-weight: 600;
            color: #007BFF;
            margin: 10px 0;
        }

        .action-card p {
            font-size: 0.9rem;
            margin: 10px 0 20px;
            color: #555;
        }

        .action-card a {
            text-decoration: none;
            background: #007BFF;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            font-size: 0.9rem;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }

        .action-card a:hover {
            background: #0056b3;
        }

        /* Footer */
        .footer {
            background: #007BFF;
            color: white;
            text-align: center;
            padding: 15px 0;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <h1>SPLASH HORIZON WATERPARK</h1>
        <a href="logout.jsp" class="logout-btn">Logout</a>
    </div>

    <!-- Hero Section -->
    <div class="hero">
        <h2>Splash Horizon Waterpark!</h2>
        <p>Explore our attractions, book your tickets, and enjoy unforgettable experiences!</p>
    </div>

    <!-- Main Content -->
    <div class="main-content"><br>
        <h1>Welcome, ${currentUser.fullName}</h1>
        <div class="actions">
            <div class="action-card">
                <h3>Buy Tickets</h3>
                <p>Get your tickets online for a seamless entry.</p>
                <a href="tickets.jsp">Buy Now</a>
            </div>
            <div class="action-card">
                <h3>Book Amenities</h3>
                <p>Reserve lockers, cabanas, and more in advance.</p>
                <a href="book-amenities.jsp">Book Now</a>
            </div>
            <div class="action-card">
                <h3>Attractions</h3>
                <p>Discover thrilling rides and fun-filled areas.</p>
                <a href="view-activities.jsp">Learn More</a>
            </div>
            <div class="action-card">
                <h3>Upcoming Tickets</h3>
                <p>View and manage your upcoming Tickets</p>
                <a href="TicketServlet?action=upcoming-tickets">View Tickets</a>
            </div>
            <div class="action-card">
                <h3>Upcoming Bookings</h3>
                <p>View and manage your upcoming Bookings</p>
                <a href="BookingServlet?action=upcoming-Bookings">View Bookings</a>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <div class="footer">
        © 2025 Splash Horizon Waterpark. All rights reserved.
    </div>
</body>
</html>
