<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.Ticket"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Ticket Details</title>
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
            position: relative; /* Keeps it in flow */
            margin-right: 20px; /* Adjust for positioning */
        }

        .back-button:hover {
            background-color: #e64a19;
        }

        h2 {
            text-align: center;
            margin-top: 20px;
            color: #2c3e50;
        }

        .form-container {
            max-width: 600px;
            margin: 20px auto;
            padding: 20px;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .form-container p {
            margin-bottom: 15px;
            font-size: 1rem;
            color: #555;
        }

        .form-container label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }

        .form-container input {
            width: 95%;
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }

/* Table Styling */
table {
    width: 90%;
    margin: 20px auto;
    border-collapse: collapse;
    background-color: #fff;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

table thead {
    background-color: #0077be;
    color: white;
}

table thead th {
    padding: 10px;
    text-align: left;
    font-size: 1rem;
    text-transform: uppercase;
}

table tbody tr:nth-child(even) {
    background-color: #f2f2f2;
}

table tbody tr:hover {
    background-color: #d0e7f9;
}

table tbody td {
    padding: 10px;
    border: 1px solid #ddd;
    font-size: 0.95rem;
}

/* Form Styling */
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

form label {
    display: block;
    margin-bottom: 5px;
    font-weight: bold;
}

form input {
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

/* Back Button Styling */
a {
    display: inline-block;
    margin: 20px auto;
    text-decoration: none;
    font-size: 1rem;
    color: #3498db;
    font-weight: bold;
    text-align: center;
}

a:hover {
    color: #2980b9;
}

/* Action Button Styling */
.edit-button {
    background-color: #28a745;
    color: white;
    border: none;
    border-radius: 5px;
    padding: 8px 12px;
    font-size: 0.9rem;
    cursor: pointer;
}

.edit-button:hover {
    background-color: #218838;
}

/* Consistent Shadows */
.box-shadow {
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

    </style>
    <!-- Include SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>
<body>
     <!-- Header Section -->
    <div class="header">
        <h1>Splash Horizon Waterpark</h1>
        <a href="StaffServlet?action=viewTickets" class="back-button">Back</a>
    </div>
     
    <h2>Ticket Details</h2>
    <form action="StaffServlet" method="post">
        <input type="hidden" name="action" value="updateTicket">
        <input type="hidden" name="ticketId" value="${ticket.ticketId}">
        <p>
            <label>User ID:</label>
            <input type="text" name="userId" value="${ticket.userId}" readonly>
        </p>
        <p>
            <label>Purchase Date:</label>
            <input type="text" name="purchaseDate" value="${ticket.purchaseDate}" readonly>
        </p>
        <p>
            <label>Visit Date:</label>
            <input type="text" name="visitDate" value="${ticket.visitDate}">
        </p>
        <p>
            <label>Ticket Type:</label>
            <input type="text" name="ticketType" value="${ticket.ticketType}">
        </p>
        <p>
            <label>Total Amount:</label>
            <input type="text" name="totalAmount" value="${ticket.totalAmount}">
        </p>
        <p>
            <label>Payment Method:</label>
            <input type="text" name="paymentMethod" value="${ticket.paymentMethod}">
        </p>
        <p>
            <label>Full Name:</label>
            <input type="text" name="fullName" value="${ticket.fullName}">
        </p>
        <p>
            <label>Email:</label>
            <input type="email" name="email" value="${ticket.email}">
        </p>
        <p>
            <label>Phone Number:</label>
            <input type="text" name="phoneNumber" value="${ticket.phoneNumber}">
        </p>
        <p>
            <button type="submit">Update Ticket</button>
        </p>
    </form>
    <form action="StaffServlet" method="get" target="_blank">
        <input type="hidden" name="action" value="printTicket">
        <input type="hidden" name="ticketId" value="${ticket.ticketId}">
        <button type="submit">Print Ticket</button>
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
                // Redirect to remove query parameters
                window.location.href = 'StaffServlet?action=viewTickets';
            });
        }
    </script>
</body>
</html>
