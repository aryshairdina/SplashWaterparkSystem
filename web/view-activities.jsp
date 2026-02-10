<!DOCTYPE html>
<!--
To change this license header, choose License Headers in Project Properties.
To change this template file, choose Tools | Templates
and open the template in the editor.
-->
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Splash Horizon Waterpark</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f0f8ff; /* Light blue background */
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: rgba(0, 119, 190, 0.8); /* Waterpark blue */
            color: #ffffff;
            padding: 15px 20px;
        }

        /* Center the h1 title while keeping the Back button on the right */
        header h1 {
            margin: 0;
            flex-grow: 1;
        }

        .back-button {
            background-color: #f0ad4e;
            color: rgba(0, 119, 190, 0.8); /* Waterpark blue */
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            margin-right: 70px;
        }

        .back-button:hover {
            background-color: rgba(0, 119, 190, 0.8); /* Waterpark blue */
            color: #ffffff;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }

        .attractions-container {
            display: grid;
            grid-template-columns: repeat(3, 1fr); /* 3 cards per row */
            gap: 20px;
        }

        .attraction-card {
            background-color: #ffffff;
            border-radius: 10px;
            padding: 15px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            text-align: center;
            transition: transform 0.3s ease;
        }

        .attraction-card:hover {
            transform: scale(1.05);
        }

        .attraction-card img {
            width: 100%;
            height: auto;
            border-radius: 10px;
        }

        .attraction-card h3 {
            color: #0077be; /* Waterpark blue */
            margin-top: 10px;
        }

        .attraction-card p {
            font-size: 1rem;
            color: #333333;
            margin-top: 10px;
        }
    </style>
</head>
<body>
    <header>
        <h1>SPLASH HORIZON WATERPARK</h1>
        <button class="back-button" onclick="window.location.href='customer-dashboard.jsp'">Back</button>
    </header>

    <div class="container">
        <div class="attractions-container">
            <!-- Attraction 1 -->
            <div class="attraction-card">
                <img src="images/activities1.png" alt="Giant Water Slide">
                <h3>Tidal Plunge</h3>
                <p>Experience the thrill of this towering pendulum ride as it swings you high above the waterpark for a breathtaking adventure.</p>
            </div>

            <!-- Attraction 2 -->
            <div class="attraction-card">
                <img src="images/activities2.png" alt="Wave Pool">
                <h3>Splash Fortress</h3>
                <p>A fun-filled multi-level water play structure with slides, fountains, and endless splashes for all ages.</p>
            </div>

            <!-- Attraction 3 -->
            <div class="attraction-card">
                <img src="images/activities3.png" alt="Lazy River">
                <h3>Wave Blaster Coaster</h3>
                <p>A high-speed water coaster that combines sharp turns, steep drops, and powerful splashes.</p>
            </div>

            <!-- Attraction 4 -->
            <div class="attraction-card">
                <img src="images/activities4.png" alt="Kids Zone">
                <h3>Whirlwind Funnel</h3>
                <p>Dive into this massive funnel slide and swirl your way through exciting twists and turns.</p>
            </div>

            <!-- Attraction 5 -->
            <div class="attraction-card">
                <img src="images/activities5.png" alt="Speed Slide">
                <h3>Jungle Splash Adventure</h3>
                <p>A playful water zone with animal-themed fountains and gentle slides, perfect for the little ones.</p>
            </div>

            <!-- Attraction 6 -->
            <div class="attraction-card">
                <img src="images/activities6.png" alt="Splash Zone">
                <h3>Surf Lagoon</h3>
                <p>Ride the waves in this giant wave pool, simulating the excitement of the open sea.</p>
            </div>
        </div>
    </div>
</body>
</html>