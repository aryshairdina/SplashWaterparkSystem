<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Upcoming Bookings</title>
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
            h2 {
                text-align: center;
                color: #2c73b2;
                margin: 20px 0;
            }

            .message {
                text-align: center;
                font-size: 16px;
                margin-bottom: 20px;
            }

            .message p {
                margin: 0;
            }

            .message .success {
                color: green;
            }

            .message .error {
                color: red;
            }

            table {
                width: 80%;
                margin: 20px auto;
                border-collapse: collapse;
                box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
                background-color: white;
                border-radius: 10px;
                overflow: hidden;
            }

            table thead {
                background-color: #2c73b2;
                color: white;
                text-align: left;
            }

            table th,
            table td {
                padding: 15px;
                text-align: center;
                border-bottom: 1px solid #ddd;
            }

            table tr:hover {
                background-color: #f1f1f1;
            }

            table tbody tr:last-child td {
                border-bottom: none;
            }

            footer {
                background-color: #2c73b2;
                color: white;
                text-align: center;
                padding: 10px 0;
                font-size: 14px;
                position: fixed;
                bottom: 0;
                width: 100%;
            }
        </style>
    </head>
    <body>
        <header>
        <h1>SPLASH HORIZON WATERPARK</h1>
        <button class="back-button" onclick="window.location.href='customer-dashboard.jsp'">Back</button>
        </header>

        <!-- Title -->
        <h2>Upcoming Bookings</h2>

        <!-- Display Messages -->
        <div class="message">
            <c:if test="${not empty message}">
                <p class="success">${message}</p>
            </c:if>
            <c:if test="${empty bookings}">
                <!--<p class="error">No upcoming bookings found.</p>-->
            </c:if>
        </div>

        <!-- Display Bookings -->
        <c:if test="${not empty bookings}">
            <table>
                <thead>
                    <tr>
                        <th>Booking</th>
                        <th>Booking Date</th>
                        <th>Amenities Type</th>
                        <th>Total Amount (RM)</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="booking" items="${bookings}">
                        <tr>
                            <td>#${booking.bookingId}</td>
                            <td>${booking.visitDate}</td>
                            <td>${booking.amenitiesType}</td>
                            <td>${booking.totalAmount}</td>
                            <td>${booking.status}</td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>

        <!-- Footer -->
        <footer>
            &copy; 2025 Splash Waterpark. All Rights Reserved.
        </footer>
    </body>
</html>
