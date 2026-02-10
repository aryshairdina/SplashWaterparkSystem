<%-- 
    Document   : editStaff
    Created on : Jan 21, 2025, 7:13:49 PM
    Author     : User
--%>

<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="model.Staff" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Splash Horizon Waterpark - Edit Staff</title>
        <style>
            /* General Body Style */
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 0;
                background: #f0f8ff;
            }

            /* Header Style */
            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                background-color: #0077be;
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
                background-color: #f0ad4e;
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
                padding: 100px 20px 20px 20px;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 80vh;
            }

            /* Form Style */
            .form-container {
                width: 100%;
                max-width: 600px;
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

            .form-container input,
            .form-container select {
                width: 95%;
                padding: 10px;
                font-size: 16px;
                border: 1px solid #ccc;
                border-radius: 5px;
                margin-bottom: 20px;
            }

            .form-container button {
                background-color: #28a745;
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                font-size: 16px;
                cursor: pointer;
                width: 100%;
            }

            .form-container button:hover {
                background-color: #218838;
            }
        </style>
    </head>
    <body>

        <!-- Header Section -->
        <div class="header">
            <h1>Edit Staff</h1>
            <a href="manageStaff.jsp" class="back-btn">Back</a>
        </div>

        <!-- Main Content -->
        <div class="container">
            <!-- Edit Staff Form -->
            <div class="form-container">
                <%
                    // Get the staff ID from the request parameter
                    String staffidStr = request.getParameter("staffid");
                    int staffid = 0;

                    if (staffidStr != null && !staffidStr.isEmpty()) {
                        try {
                            staffid = Integer.parseInt(staffidStr);
                        } catch (NumberFormatException e) {
                            out.println("Error: Invalid staffid format.");
                            return;
                        }
                    } else {
                        out.println("Error: Missing staffid.");
                        return;
                    }

                    // Database connection details
                    Connection conn = null;
                    PreparedStatement stmt = null;
                    ResultSet rs = null;

                    try {
                        // Establish connection to the Derby database
                        conn = DriverManager.getConnection("jdbc:derby://localhost:1527/splash_waterpark", "app", "app");

                        // SQL query to get the staff details by staffid
                        stmt = conn.prepareStatement("SELECT * FROM STAFF WHERE staffid = ?");
                        stmt.setInt(1, staffid);
                        rs = stmt.executeQuery();

                        // Check if the staff exists
                        if (rs.next()) {
                            String fullname = rs.getString("fullname");
                            String staffrole = rs.getString("staffrole");
                            String email = rs.getString("email");
                            String phonenumber = rs.getString("phonenumber");
                            String username = rs.getString("username");
                            String password = rs.getString("password");
                %>

                <form action="editStaffServlet" method="POST">
                    <!-- Hidden field for staff ID -->
                    <input type="hidden" name="staffid" value="<%= staffid %>">

                    <!-- Full Name -->
                    <label for="fullname">Full Name</label>
                    <input type="text" id="fullname" name="fullname" value="<%= fullname %>" required>

                    <!-- Role Selection -->
                    <label for="staffrole">Role</label>
                    <select id="staffrole" name="staffrole" required>
                        <option value="" disabled>Select Role</option>
                        <option value="Manager" <%= "Manager".equals(staffrole) ? "selected" : "" %>>Manager</option>
                        <option value="Staff" <%= "Staff".equals(staffrole) ? "selected" : "" %>>Staff</option>
                    </select>

                    <!-- Email -->
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" value="<%= email %>" required>

                    <!-- Phone Number -->
                    <label for="phonenumber">Phone Number</label>
                    <input type="text" id="phonenumber" name="phonenumber" value="<%= phonenumber %>" required>

                    <!-- Username -->
                    <input type="hidden" name="username" value="<%= username %>">

                    <!-- Password -->
                    <input type="hidden" name="password" value="<%= password %>">

                    <button type="submit">Update Staff</button>
                </form>


                <% 
                        } else {
                            out.println("Staff not found.");
                        }
                    } catch (SQLException e) {
                        e.printStackTrace();
                        out.println("Database connection error.");
                    } finally {
                        try {
                            if (rs != null) rs.close();
                            if (stmt != null) stmt.close();
                            if (conn != null) conn.close();
                        } catch (SQLException e) {
                            e.printStackTrace();
                        }
                    }
                %>
            </div>
        </div>

    </body>
</html>