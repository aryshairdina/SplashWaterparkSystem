<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Buy Ticket</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script> <!-- SweetAlert2 -->
    <style>
        /* General Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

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

        /* Page Heading */
        h1.page-title {
            text-align: center;
            color: #007BFF;
            font-weight: 600;
            margin: 20px 0;
        }

        /* Pricing Table */
        .pricing-table {
            margin: 20px auto;
            max-width: 800px;
            border-collapse: collapse;
            width: 100%;
            text-align: center;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        .pricing-table th, .pricing-table td {
            padding: 15px;
            border: 1px solid #ddd;
        }

        .pricing-table th {
            background-color: rgba(0, 119, 190, 0.8);
            color: white;
            font-weight: 600;
        }

        .pricing-table tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        /* Form Section */
        .ticket-form {
            margin: 20px auto;
            max-width: 800px;
            width: 100%;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }

        .ticket-form h2 {
            color: #007BFF;
            text-align: center;
            margin-bottom: 20px;
            font-weight: 600;
        }

        .ticket-form form {
            display: grid;
            gap: 15px;
        }

        .ticket-form input, .ticket-form button, .ticket-form select {
            padding: 12px 15px;
            border-radius: 5px;
            border: 1px solid #ddd;
            font-size: 1rem;
            width: 100%;
        }

        .ticket-form input:focus, .ticket-form select:focus {
            border-color: #007BFF;
            outline: none;
        }

        .ticket-form button {
            background-color: #007BFF;
            color: white;
            font-weight: 600;
            border: none;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .ticket-form button:hover {
            background-color: #0056b3;
        }

        .hidden {
            display: none;
        }

        /* Footer */
        .footer {
            background-color: #007BFF;
            color: white;
            text-align: center;
            padding: 10px 0;
            margin-top: auto;
        }
    </style>
    <script>
        function calculateTotal() {
            const ticketType = document.getElementById('ticketType').value;
            const adultQty = parseInt(document.getElementById('adultQuantity').value) || 0;
            const kidQty = parseInt(document.getElementById('kidQuantity').value) || 0;
            const seniorQty = parseInt(document.getElementById('seniorQuantity').value) || 0;

            let adultPrice = 0, kidPrice = 0, seniorPrice = 0;
            if (ticketType === "Adventure Pass") {
                adultPrice = 50; kidPrice = 30; seniorPrice = 40;
            } else if (ticketType === "Express Access") {
                adultPrice = 70; kidPrice = 50; seniorPrice = 60;
            } else if (ticketType === "VIP Splash Pass") {
                adultPrice = 100; kidPrice = 70; seniorPrice = 80;
            }

            const totalAmount = (adultQty * adultPrice) + (kidQty * kidPrice) + (seniorQty * seniorPrice);
            document.getElementById('totalAmount').value = totalAmount.toFixed(2);
        }

    </script>
</head>
<body>
    <!-- Header Section -->
    <header>
        <h1>SPLASH HORIZON WATERPARK</h1>
        <button class="back-button" onclick="window.location.href='customer-dashboard.jsp'">Back</button>
    </header>

    <!-- Page Heading -->
    <h1 class="page-title">Buy Your Tickets</h1>

    <!-- Pricing Table -->
    <table class="pricing-table">
        <thead>
            <tr>
                <th>Ticket Type</th>
                <th>Adult Price</th>
                <th>Kid Price</th>
                <th>Senior Price</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td>Adventure Pass</td>
                <td>RM 50</td>
                <td>RM 30</td>
                <td>RM 40</td>
            </tr>
            <tr>
                <td>Express Access</td>
                <td>RM 70</td>
                <td>RM 50</td>
                <td>RM 60</td>
            </tr>
            <tr>
                <td>VIP Splash Pass</td>
                <td>RM 100</td>
                <td>RM 70</td>
                <td>RM 80</td>
            </tr>
        </tbody>
    </table>

    <script>
        // Display SweetAlert2 success popup if message exists
        window.onload = function () {
            const successMessage = '<c:out value="${message}" />';
            if (successMessage) {
                Swal.fire({
                    icon: 'success',
                    title: 'Congratulations!',
                    text: successMessage,
                    confirmButtonText: 'OK',
                    confirmButtonColor: '#007BFF'
                }).then(() => {
                    // Optional: Redirect to another page after alert
                    window.location.href = 'buy_ticket.jsp';
                });
            }
        };
    </script>

    <!-- Ticket Form -->
    <div class="ticket-form">
        <h2>Fill Out Your Details</h2>
        <form action="TicketServlet" method="post">
            <input type="hidden" name="action" value="buyTicket">
            <input type="date" name="visitDate" placeholder="Visit Date" required>
            
            <!-- Dropdown for Ticket Type -->
            <select name="ticketType" id="ticketType" onchange="calculateTotal()" required>
                <option value="" disabled selected>Select Ticket Type</option>
                <option value="Adventure Pass">Adventure Pass</option>
                <option value="Express Access">Express Access</option>
                <option value="VIP Splash Pass">VIP Splash Pass</option>
            </select>
            
            <input type="number" id="adultQuantity" name="adultQuantity" placeholder="Number of Adult Tickets" oninput="calculateTotal()" required>
            <input type="number" id="kidQuantity" name="kidQuantity" placeholder="Number of Kid Tickets" oninput="calculateTotal()" required>
            <input type="number" id="seniorQuantity" name="seniorQuantity" placeholder="Number of Senior Tickets" oninput="calculateTotal()" required>
            
            <input type="text" id="totalAmount" name="totalAmount" placeholder="Total Amount ($)" readonly>
            
            <!-- Payment Method -->
            <select name="paymentMethod" id="paymentMethod" required>
                <option value="" disabled selected>Select Payment Method</option>
                <option value="QR Payment">QR Payment</option>
                <option value="Cash">Cash</option>
                <option value="Debit/Credit">Debit/Credit Card</option>
            </select>
            
            
            <input type="email" name="email" placeholder="Email" required>
            <input type="text" name="phoneNumber" placeholder="Phone Number" required>
            <input type="text" name="fullName" placeholder="Full Name" required>
            <button type="submit">Pay Now</button>
        </form>
    </div>
    <!-- Footer -->
    <footer class="footer">
        © 2025 Splash Horizon Waterpark. All rights reserved.
    </footer>
</body>
</html>
