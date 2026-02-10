<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ticket Confirmation</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f3f6fd;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .confirmation-card {
            background: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            width: 90%;
            max-width: 600px;
            text-align: center;
        }

        .confirmation-card h1 {
            color: #007BFF;
            font-size: 2rem;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .confirmation-card p {
            font-size: 1rem;
            margin: 10px 0;
            color: #555;
        }

        .confirmation-card .details {
            margin: 20px 0;
            text-align: left;
        }

        .confirmation-card .details p {
            font-size: 1rem;
            line-height: 1.6;
            color: #333;
        }

        .confirmation-card .ticket-id {
            font-weight: 600;
            color: #28a745;
            margin-bottom: 15px;
        }

        .confirmation-card button {
            background-color: #007BFF;
            color: white;
            font-weight: 600;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-top: 20px;
        }

        .confirmation-card button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="confirmation-card">
        <c:choose>
            <c:when test="${not empty ticket}">
                <h1>Confirmation # ${ticket.ticketId}</h1>
                <h2>Thank you, ${currentUser.fullName} !</h2>
                <h2>Your ticket is confirmed.</h2>
                <div class="details">
                    <p><strong>Ticket Type:</strong> ${ticket.ticketType}</p>
                    <p><strong>Full Name:</strong> ${ticket.fullName}</p>
                    <p><strong>Email:</strong> ${ticket.email}</p>
                    <p><strong>Phone Number:</strong> ${ticket.phoneNumber}</p>
                    <p><strong>Adult Tickets:</strong> ${ticket.adultQuantity}</p>
                    <p><strong>Kid Tickets:</strong> ${ticket.kidQuantity}</p>
                    <p><strong>Senior Tickets:</strong> ${ticket.seniorQuantity}</p>
                </div>
                <button onclick="window.location.href='customer-dashboard.jsp'">Back to Dashboard</button>
            </c:when>
            <c:otherwise>
                <h1>Error</h1>
                <p>Unable to fetch ticket details. Please try again later.</p>
                <button onclick="window.location.href='buy_ticket.jsp'">Go Back</button>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
