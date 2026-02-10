<%-- 
    Document   : addStaff
    Created on : Jan 21, 2025, 7:14:32 PM
    Author     : User
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Splash Horizon Waterpark - Add Staff</title>
        <style>
            /* General Body Style */
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 0;
                background: #f0f8ff; /* Light background color */
            }

            /* Header Style */
            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                background-color: #0077be; /* Waterpark blue */
                padding: 20px 40px;
                color: white;
                position: fixed;
                top: 0;
                width: 100%;
                z-index: 1000;
            }

            .header h1 {
                font-size: 24px;
                margin: 0;
                text-transform: uppercase;
            }

            .back-btn {
                background-color: #f0ad4e; /* Orange color for back */
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                font-size: 16px;
                cursor: pointer;
                margin-right: 70px;
            }

            .back-btn:hover {
                background-color: #ec971f;
            }

            /* Main Content Style */
            .container {
                padding: 100px 20px 20px 20px; /* Added more top padding to push content down */
                display: flex;
                justify-content: center;
                align-items: center;
                height: 80vh; /* Full viewport height */
            }

            /* Form Style */
            .form-container {
                width: 100%;
                max-width: 600px; /* Maximum width for the form */
                background: white;
                padding: 20px;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
                border-radius: 8px;
            }

            .form-container label {
                display: block;
                margin: 10px 0 5px;
                font-size: 16px;
            }

            .form-container input {
                width: 95%; /* Ensure input fields and select take full width of the form container */
                padding: 10px;
                font-size: 16px;
                border: 1px solid #ccc;
                border-radius: 5px;
                margin-bottom: 20px;
            }
            
            .form-container select {
                width: 98%; /* Ensure input fields and select take full width of the form container */
                padding: 10px;
                font-size: 16px;
                border: 1px solid #ccc;
                border-radius: 5px;
                margin-bottom: 20px;
            }

            .form-container button {
                background-color: #28a745; /* Green for submit */
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                font-size: 16px;
                cursor: pointer;
                width: 100%; /* Make the button full width */
            }

            .form-container button:hover {
                background-color: #218838;
            }
        </style>
    </head>
    <body>

        <!-- Header Section -->
        <div class="header">
            <h1>Add New Staff</h1>
            <a href="manageStaff.jsp" class="back-btn">Back</a>
        </div>

        <!-- Main Content -->
        <div class="container">
            <!-- Add Staff Form -->
            <div class="form-container">
                <form action="addStaffServlet" method="POST">
                    <label for="fullname">Full Name</label>
                    <input type="text" id="fullname" name="fullname" required>

                    <label for="staffrole">Role</label>
                    <select id="staffrole" name="staffrole" required>
                        <option value="" disabled selected>Select Role</option>
                        <option value="Manager">Manager</option>
                        <option value="Staff">Staff</option>
                        <!-- You can add more roles as needed -->
                    </select>

                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" required>

                    <label for="phonenumber">Phone Number</label>
                    <input type="text" id="phonenumber" name="phonenumber" required>

                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" required>

                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required>

                    <button type="submit">Add Staff</button>
                </form>
            </div>
        </div>

    </body>
</html>