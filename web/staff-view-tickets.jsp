<%@page import="model.Ticket"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Tickets</title>
    <style>
        /* General Styling */
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            color: #333;
            margin: 0;
            padding: 0;
        }

        .header {
            background-color: #0077be;
            color: white;
            padding: 15px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .header h1 {
            margin: 0;
            font-size: 1.8rem;
            font-weight: bold;
            text-transform: uppercase;
        }

        .back-button {
            background-color: #ff5722;
            color: white;
            border: none;
            border-radius: 5px;
            padding: 10px 15px;
            font-size: 14px;
            cursor: pointer;
            text-decoration: none;
        }

        .back-button:hover {
            background-color: #e64a19;
        }

        h2 {
            text-align: center;
            margin-top: 20px;
            color: #2c3e50;
        }

        p {
            text-align: center;
            font-size: 16px;
        }

        form {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin: 20px 0;
        }

        form input, form button {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
        }

        form button {
            background-color: #3498db;
            color: white;
            border: none;
            cursor: pointer;
        }

        form button:hover {
            background-color: #2980b9;
        }

        table {
            width: 90%;
            margin: 20px auto;
            border-collapse: collapse;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        table th, table td {
            padding: 15px;
            text-align: left;
            border: 1px solid #ddd;
        }

        table th {
            background-color: #2c3e50;
            color: white;
            font-weight: bold;
        }

        table tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        table tr:hover {
            background-color: #f1f1f1;
        }

        .error {
            color: red;
            text-align: center;
        }

        .back-link {
            display: block;
            text-align: center;
            margin: 20px 0;
            color: #2c3e50;
            font-weight: bold;
            text-decoration: none;
        }

        .back-link:hover {
            color: #2980b9;
        }

        button[type="submit"] {
            padding: 10px 15px;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            background-color: #27ae60;
        }

        button[type="submit"]:hover {
            background-color: #1e8449;
        }
    </style>
</head>
<body>
    <!-- Header Section -->
    <div class="header">
        <h1>Splash Horizon Waterpark</h1>
        <a href="staff-dashboard.jsp" class="back-button">Back</a>
    </div>

    <h2>All Tickets</h2>

    <c:if test="${not empty errorMessage}">
        <p class="error">${errorMessage}</p>
    </c:if>

    <!-- Search Form -->
    <form action="StaffServlet" method="get">
        <input type="hidden" name="action" value="searchTicket">
        <label for="ticketId">Search by Ticket ID:</label>
        <input type="text" name="ticketId" id="ticketId" placeholder="Enter Ticket ID">
        <button type="submit" style="background-color: #3498db; color: white;">Search</button>
        <a href="StaffServlet?action=viewTickets">
            <button type="button" style="background-color: #3498db; color: white;">Reset</button>
        </a>
    </form>

    <br>

    <!-- Tickets Table -->
    <table>
        <thead>
            <tr>
                <th>Ticket ID</th>
                <th>User ID</th>
                <th>Purchase Date</th>
                <th>Visit Date</th>
                <th>Ticket Type</th>
                <th>Total Amount</th>
                <th>Payment Method</th>
                <th>Adult Quantity</th>
                <th>Kid Quantity</th>
                <th>Senior Quantity</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="ticket" items="${tickets}">
                <tr>
                    <td>${ticket.ticketId}</td>
                    <td>${ticket.userId}</td>
                    <td>${ticket.purchaseDate}</td>
                    <td>${ticket.visitDate}</td>
                    <td>${ticket.ticketType}</td>
                    <td>${ticket.totalAmount}</td>
                    <td>${ticket.paymentMethod}</td>
                    <td>${ticket.adultQuantity}</td>
                    <td>${ticket.kidQuantity}</td>
                    <td>${ticket.seniorQuantity}</td>
                    <td>
                        <form action="StaffServlet" method="get">
                            <input type="hidden" name="action" value="viewTicketDetails">
                            <input type="hidden" name="ticketId" value="${ticket.ticketId}">
                            <button type="submit">Edit</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
