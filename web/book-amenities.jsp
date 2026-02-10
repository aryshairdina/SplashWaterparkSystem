<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.net.URLDecoder"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Book Amenities</title>
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script>
            // Function to display SweetAlert2 notifications
            function showAlert(status, message) {
                Swal.fire({
                    title: status === "success" ? "Success!" : "Error!",
                    text: message,
                    icon: status,
                    confirmButtonText: "OK"
                });
            }

            // Function to update total amount and selected amenities
            function updateTotalAmount() {
                let total = 0;
                let selectedAmenities = [];
                
                if (document.getElementById("cabana").checked) {
                    total += 130; // Price for Private Cabana
                    selectedAmenities.push("Private Cabana");
                }

                if (document.getElementById("doubleTube").checked) {
                    total += 25; // Price for Double Tube
                    selectedAmenities.push("Double Tube");
                }

                document.getElementById("totalAmount").value = total;
                document.getElementById("amenitiesType").value = selectedAmenities.join(", ");
            }
        </script>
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


            footer {
                background-color: #2c73b2;
                color: white;
                text-align: center;
                padding: 10px;
                font-size: 14px;
                position: fixed;
                bottom: 0;
                width: 100%;
            }

            h2 {
                text-align: center;
                color: #2c73b2;
                margin-top: 20px;
            }

            form {
                width: 50%;
                margin: auto;
                background: #ffffff;
                border-radius: 10px;
                box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
                padding: 20px;
                margin-top: 30px;
            }

            label {
                font-weight: bold;
                color: #444;
                margin-bottom: 10px;
                display: block;
            }

            input[type="date"],
            input[type="text"],
            input[type="hidden"],
            select,
            .btnproceed {
                width: 90%;
                margin: 10px auto;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 5px;
                font-size: 16px;
                display: block;
            }

            .btnproceed {
                background-color: #0099ff;
                color: white;
                font-size: 18px;
                cursor: pointer;
                transition: background-color 0.3s;
                border: none;
                text-transform: uppercase;
            }

            .btnproceed:hover {
                background-color: #007acc;
            }

            .amenities {
                display: flex;
                justify-content: center;
                gap: 20px;
                margin-top: 20px;
            }

            .amenity {
                width: 40%;
                text-align: center;
                border: 1px solid #ccc;
                border-radius: 10px;
                padding: 10px;
                background-color: #ffffff;
                box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
                transition: transform 0.3s ease, box-shadow 0.3s ease;
            }

            .amenity:hover {
                transform: translateY(-5px);
                box-shadow: 0px 6px 10px rgba(0, 0, 0, 0.2);
            }

            .amenity img {
                width: 100%;
                height: auto;
                border-radius: 10px;
                object-fit: cover;
                margin-bottom: 10px;
            }

            .amenity p {
                font-weight: bold;
                color: #444;
                margin: 10px 0 5px;
            }

        </style>
    </head>
    <body>
        <header>
        <h1>SPLASH HORIZON WATERPARK</h1>
        <button class="back-button" onclick="window.location.href='customer-dashboard.jsp'">Back</button>
        </header>

        <h2>Book Amenities</h2>

        <!-- Form to book amenities -->
        <form action="BookingServlet" method="post">
            <!-- Hidden input for action -->
            <input type="hidden" name="action" value="bookAmenity">

            <!-- Select Visit Date -->
            <label>Select Visit Date:</label>
            <input type="date" name="visitDate" required><br>

            <!-- Amenities Selection -->
            <h3 style="color: #2c73b2;">Choose Your Amenities:</h3>
            <div class="amenities">
                <!-- Private Cabana -->
                <div class="amenity">
                    <img src="images/cabana.png" alt="Private Cabana">
                    <p>Private Cabana</p>
                    <p><strong>RM130/day</strong></p>
                    <input type="checkbox" id="cabana" onclick="updateTotalAmount()">
                    <label for="cabana">Select this Option</label>
                </div>

                <!-- Double Tube -->
                <div class="amenity">
                    <img src="images/waterpark-tube.png" alt="Double Tube">
                    <p>Double Tube</p>
                    <p><strong>RM25/day</strong></p>
                    <input type="checkbox" id="doubleTube" onclick="updateTotalAmount()">
                    <label for="doubleTube">Select this Option</label>
                </div>
            </div><br><br>

            <!-- Hidden input to hold comma-separated amenities -->
            <input type="hidden" id="amenitiesType" name="amenitiesType" required>

            <!-- Total Amount -->
            <label>Total Amount (RM):</label>
            <input type="text" id="totalAmount" name="totalAmount" readonly required><br>

            <!-- Payment Method -->
            <h3 class="payment-method" style="color: #2c73b2;">Select Payment Method:</h3>
            <div class="payment-method">
                <label for="paymentMethod">Payment Method:</label>
                <select id="paymentMethod" name="paymentMethod" required>
                    <option value="" disabled selected>Select a Payment Method</option>
                    <option value="Credit/Debit Card">Credit/Debit Card</option>
                    <option value="QR Payment">QR Payment</option>
                </select>
            </div>

            <!-- Submit Button -->
            <button type="submit" class="btnproceed">Proceed</button>
        </form><br><br><br><br>

        <%-- SweetAlert2 Notification Logic --%>
        <%
            String status = request.getParameter("status");
            String message = request.getParameter("message");
            if (status != null && message != null) {
                status = URLDecoder.decode(status, "UTF-8");
                message = URLDecoder.decode(message, "UTF-8");
        %>
        <script>
            // Trigger SweetAlert2
            showAlert('<%= status %>', '<%= message %>');
        </script>
        <%
            }
        %>

        <!-- Footer -->
        <footer>
            © 2025 Splash Waterpark. All Rights Reserved.
        </footer>
    </body>
</html>
