<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@page import="model.Ticket"%>
<!DOCTYPE html>
<html>
<head>
    <title>Print Ticket</title>
    <style>
        /* General Styling */
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f4f4f9;
            color: #333;
            margin: 0;
            padding: 20px;
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
            font-size: 1.8rem;
        }

        /* Ticket Details Container */
        .ticket-container {
            max-width: 600px;
            margin: 0 auto;
            background: #ffffff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .ticket-container p {
            font-size: 1rem;
            margin-bottom: 15px;
            line-height: 1.5;
        }

        .ticket-container strong {
            color: #2c3e50;
        }

        /* Thank You Message */
        .thank-you {
            margin-top: 30px;
            text-align: center;
            font-size: 1.2rem;
            font-weight: bold;
            color: #27ae60;
        }

        /* Print Button */
        button {
            display: block;
            width: 100%;
            padding: 10px 20px;
            margin-top: 20px;
            font-size: 1rem;
            font-weight: bold;
            color: white;
            background-color: #3498db;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-transform: uppercase;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #2980b9;
        }

        /* Print-Friendly Styling */
        @media print {
            body {
                background: white;
            }
            .ticket-container {
                box-shadow: none;
                border: 1px solid #ddd;
            }
            button {
                display: none; /* Hide the print button during printing */
            }
            .thank-you {
                color: #000;
            }
        }
        
        /* Logo Styling */
        .logo {
            text-align: center; /* Center the logo horizontally */
            margin-bottom: 20px;
        }

        .logo img {
            display: inline-block; /* Ensure the image aligns centrally */
            max-width: 150px;
            height: auto;
        }    </style>
</head>
<body>
    
    <div class="ticket-container">
        <!-- Logo Section -->
        <div class="logo">
            <img src="images/logo.png" alt="Splash Logo">
        </div>
        
        <h2>Ticket Details</h2>
        <p><strong>Ticket ID:</strong> ${ticket.ticketId}</p>
        <p><strong>Full Name:</strong> ${ticket.fullName}</p>
        <p><strong>Email:</strong> ${ticket.email}</p>
        <p><strong>Phone Number:</strong> ${ticket.phoneNumber}</p>
        <p><strong>Visit Date:</strong> ${ticket.visitDate}</p>
        <p><strong>Ticket Type:</strong> ${ticket.ticketType}</p>
        <p><strong>Adult Quantity:</strong> ${ticket.adultQuantity}</p>
        <p><strong>Kid Quantity:</strong> ${ticket.kidQuantity}</p>
        <p><strong>Senior Quantity:</strong> ${ticket.seniorQuantity}</p>
        <p><strong>Total Amount:</strong> ${ticket.totalAmount}</p>
        <button onclick="window.print()">Print</button>
        <button onclick="window.location.href='StaffServlet?action=viewTickets'">Back to Dashboard</button>
        <div class="thank-you">
            Thank you for visiting! We hope to see you again soon.
        </div>
    </div>
</body>
</html>