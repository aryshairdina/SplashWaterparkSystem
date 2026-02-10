<%@page import="dao.BookingDAO"%>
<%@page import="model.Booking"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Booking</title>
    <style>
        /* General Styling */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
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
            color: #2c3e50;
            margin: 20px 0;
        }

        form {
            background: #ffffff;
            margin: 20px auto;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            max-width: 600px;
        }

        form p {
            margin-bottom: 15px;
            font-size: 1rem;
            color: #555;
        }

        form input, form select {
            width: 95%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }

        form button {
            width: 100%;
            padding: 10px;
            font-size: 1rem;
            font-weight: bold;
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        form button:hover {
            background-color: #2980b9;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            font-size: 1rem;
            color: #3498db;
            font-weight: bold;
            text-align: center;
        }

        a:hover {
            color: #2980b9;
        }
    </style>
    <!-- SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>
    <!-- Header Section -->
    <div class="header">
        <h1>Splash Horizon Waterpark</h1>
        <a href="StaffServlet?action=viewBookings" class="back-button">Back</a>
    </div>

    <h2>Manage Booking</h2>

    <%
        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        BookingDAO bookingDAO = new BookingDAO();
        Booking booking = bookingDAO.getBookingById(bookingId); // Fetch booking details
    %>

    <form action="StaffServlet" method="post">
        <input type="hidden" name="action" value="updateBooking">
        <input type="hidden" name="bookingId" value="<%= booking.getBookingId() %>">
        <p>
            User ID: <input type="text" name="userId" value="<%= booking.getUserId() %>" readonly>
        </p>
        <p>
            Booking Date: <input type="text" name="bookingDate" value="<%= booking.getBookingDate() %>" readonly>
        </p>
        <p>
            Status:
            <br><select name="status">
                <option value="Pending" <%= "Pending".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Pending</option>
                <option value="activated" <%= "activated".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Activated</option>
                <option value="cancelled" <%= "cancelled".equalsIgnoreCase(booking.getStatus()) ? "selected" : "" %>>Cancelled</option>
            </select>
        </p>
        <p>
            Total Amount: <input type="text" name="totalAmount" value="<%= booking.getTotalAmount() %>">
        </p>
        <p>
            Payment Method: <input type="text" name="paymentMethod" value="<%= booking.getPaymentMethod() %>">
        </p>
        <p>
            Amenities Type: <input type="text" name="amenitiesType" value="<%= booking.getAmenitiesType() %>">
        </p>
        <p>
            Visit Date: <input type="text" name="visitDate" value="<%= booking.getVisitDate() %>">
        </p>
        <button type="submit">Update Booking</button>
    </form>

    <!-- SweetAlert2 for Success Notification -->
    <script>
        // Check for success messages from the URL
        const urlParams = new URLSearchParams(window.location.search);
        const successMessage = urlParams.get('successMessage');
        if (successMessage) {
            Swal.fire({
                title: 'Success!',
                text: successMessage,
                icon: 'success',
                confirmButtonColor: '#27ae60',
            }).then(() => {
                // Redirect to StaffServlet?action=viewBookings after clicking OK
                window.location.href = 'StaffServlet?action=viewBookings';
            });
        }
    </script>
</body>
</html>
