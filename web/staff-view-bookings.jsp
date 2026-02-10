<%@page import="model.Booking"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Bookings</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            color: #333;
            margin: 0;
            padding: 0;
        }

        /* Header Styling */
        .header {
            background-color: #0077be;
            color: white;
            padding: 10px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .header h1 {
            margin: 0;
            font-size: 1.5rem;
            font-weight: bold;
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

        form {
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 20px 0;
        }

        form input, form button {
            margin: 0 5px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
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

        a {
            text-decoration: none;
            color: #3498db;
        }

        a:hover {
            color: #2980b9;
        }

        .back-link {
            display: block;
            text-align: center;
            margin: 20px 0;
            color: #2c3e50;
            font-weight: bold;
        }

        .back-link:hover {
            color: #2980b9;
        }

        button[type="submit"], button.confirm-button {
            padding: 10px;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        button[type="submit"].activate, button.confirm-button.activate {
            background-color: #27ae60;
        }

        button[type="submit"].activate:hover, button.confirm-button.activate:hover {
            background-color: #1e8449;
        }

        button[type="submit"].return, button.confirm-button.return {
            background-color: #e74c3c;
        }

        button[type="submit"].return:hover, button.confirm-button.return:hover {
            background-color: #c0392b;
        }

        .manage-button {
            display: inline-block;
            padding: 10px 15px;
            color: white;
            background-color: #3498db;
            border: none;
            border-radius: 4px;
            text-align: center;
            text-decoration: none;
            cursor: pointer;
            font-size: 14px;
        }

        .manage-button:hover {
            background-color: #2980b9;
        }
    </style>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>
    <!-- Header Section -->
    <div class="header">
        <h1>Splash Horizon Waterpark</h1>
        <a href="staff-dashboard.jsp" class="back-button">Back</a>
    </div>

    <h2>All Bookings</h2>
    
    <!-- Search Form -->
    <form action="StaffServlet" method="get">
        <input type="hidden" name="action" value="searchBooking">
        <label for="bookingId">Search by Booking ID:</label>
        <input type="text" id="bookingId" name="bookingId" placeholder="Enter Booking ID">
        <button type="submit">Search</button>
        <a href="StaffServlet?action=viewBookings"><button type="button">Reset</button></a>
    </form>
    
    <%
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
    System.out.println("Bookings size in JSP: " + (bookings == null ? "null" : bookings.size())); 
    %>

    <table>
    <thead>
        <tr>
            <th>Booking ID</th>
            <th>User ID</th>
            <th>Booking Date</th>
            <th>Status</th>
            <th>Total Amount</th>
            <th>Payment Method</th>
            <th>Amenities Type</th>
            <th>Visit Date</th>
            <th>Actions</th>
            <th>Update</th>
        </tr>
    </thead>
    <tbody>
    <c:if test="${empty bookings}">
        <tr>
            <td colspan="10" style="text-align: center;">No bookings available.</td>
        </tr>
    </c:if>
    <c:forEach var="booking" items="${bookings}">
        <tr>
            <td>${booking.bookingId}</td>
            <td>${booking.userId}</td>
            <td>${booking.bookingDate}</td>
            <td>${booking.status}</td>
            <td>${booking.totalAmount}</td>
            <td>${booking.paymentMethod}</td>
            <td>${booking.amenitiesType}</td>
            <td>${booking.visitDate}</td>
            <td>
                <a href="manage-booking.jsp?bookingId=${booking.bookingId}" class="manage-button">Manage</a>
            </td>
            <td>
                <form action="StaffServlet" method="post" class="booking-form">
                    <input type="hidden" name="action" value="${booking.status == 'Pending' ? 'activateBooking' : 'returnBooking'}">
                    <input type="hidden" name="bookingId" value="${booking.bookingId}">
                    <button type="button" class="${booking.status == 'Pending' ? 'activate' : 'return'} confirm-button" 
                            data-action="${booking.status == 'Pending' ? 'Activate' : 'Return'}">
                        ${booking.status == 'Pending' ? 'Activate' : 'Return'}
                    </button>
                </form>
            </td>
        </tr>
    </c:forEach>
    </tbody>
    </table>
    
    <script>
        // Add event listeners to buttons
        document.querySelectorAll('.confirm-button').forEach(button => {
            button.addEventListener('click', function () {
                const action = this.getAttribute('data-action');
                const form = this.closest('.booking-form');

                Swal.fire({
                    title: `Are you sure you want to proceed?`,
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonColor: action === 'Activate' ? '#27ae60' : '#e74c3c',
                    cancelButtonColor: '#d33',
                    confirmButtonText: `Yes, ${action}!`
                }).then((result) => {
                    if (result.isConfirmed) {
                        form.submit();
                    }
                });
            });
        });
    </script>
</body>
</html>
