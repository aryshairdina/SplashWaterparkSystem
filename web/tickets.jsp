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
            padding: 15px;
        }

        header h1 {
            margin: 0;
            flex-grow: 1;
        }

        .back-button {
            background-color: #f0ad4e;
            color: #ffffff;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            margin-left: 20px;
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

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
        }

        .card {
            background-color: #ffffff;
            border: 1px solid #ddd;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .card-body {
            padding: 15px;
        }

        .card-body h3 {
            font-size: 1.2rem;
            color: #0077be; /* Waterpark blue */
            margin: 10px 0;
        }

        .card-body p {
            font-size: 0.9rem;
            color: #333333;
            margin: 10px 0;
        }

        .card-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 15px;
            background-color: #f9f9f9;
            border-top: 1px solid #ddd;
        }

        .btn {
            padding: 8px 12px;
            background-color: rgba(0, 119, 190, 0.8); /* Waterpark blue */
            color: #ffffff;
            border: none;
            border-radius: 5px;
            font-size: 0.9rem;
            cursor: pointer;
            text-decoration: none;
        }

        .btn:hover {
            background-color: #0077be; /* Darker blue on hover */
            color: #ffffff;
        }

        .price {
            font-size: 1rem;
            font-weight: bold;
            color: #333333;
        }
    </style>
</head>
<body>
    <header>
        <h1>SPLASH HORIZON WATERPARK</h1>
        <button class="back-button" onclick="history.back()">Back</button>
    </header>

    <div class="container">
        <div class="grid">
            <!-- Attraction 1 -->
            <div class="card">
                <img src="images/one-day.png" alt="Giant Water Slide">
                <div class="card-body">
                    <h3>Adventure Pass</h3>
                    <p>Enjoy a full day of unlimited access to all waterpark attractions.</p>
                </div>
                <div class="card-footer">
                    <span class="price"></span>
                    <a href="buy_ticket.jsp" class="btn">Book Now</a>
                </div>
            </div>

            <!-- Attraction 2 -->
            <div class="card">
                <img src="images/fast-lane.png" alt="Wave Pool">
                <div class="card-body">
                    <h3>Express Access</h3>
                    <p>Skip the lines and dive straight into the fun with priority access.</p>
                </div>
                <div class="card-footer">
                    <span class="price"></span>
                    <a href="buy_ticket.jsp" class="btn">Book Now</a>
                </div>
            </div>

            <!-- Attraction 3 -->
            <div class="card">
                <img src="images/ultimate-pass.png" alt="Lazy River">
                <div class="card-body">
                    <h3>VIP Splash Pass</h3>
                    <p>Experience the ultimate waterpark adventure with exclusive perks and premium access.</p>
                </div>
                <div class="card-footer">
                    <span class="price"></span>
                    <a href="buy_ticket.jsp" class="btn">Book Now</a>
                </div>
            </div>

            <!-- Add more attractions here -->
        </div>
    </div>
</body>
</html>