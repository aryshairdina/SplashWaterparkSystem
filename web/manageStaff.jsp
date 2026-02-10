<%-- 
    Document   : manage-staff
    Created on : Jan 19, 2025, 11:54:13 PM
    Author     : User
--%>

<%@page import="model.Staff"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Staff</title>
</head>
<body>
    <h1>Manage Staff</h1>

    <!-- Add New Staff -->
    <form action="StaffServlet" method="post">
        <input type="hidden" name="action" value="addStaff">
        <h3>Add New Staff</h3>
        Full Name: <input type="text" name="fullName"><br>
        Email: <input type="email" name="email"><br>
        Phone Number: <input type="text" name="phoneNumber"><br>
        Username: <input type="text" name="username"><br>
        Password: <input type="password" name="password"><br>
        Staff Role: <input type="text" name="staffRole"><br> <!-- Staff Role -->
        <button type="submit">Add Staff</button>
    </form>

    <!-- Search Staff -->
    <form action="StaffServlet" method="get">
        <input type="hidden" name="action" value="searchStaff">
        <h3>Search Staff</h3>
        Staff ID: <input type="text" name="staffId">
        <button type="submit">Search</button>
        <a href="StaffServlet?action=listStaff"><button type="button">Reset</button></a>
    </form>

    <!-- Display Error Message -->
    <%
        String errorMessage = (String) request.getAttribute("errorMessage");
        if (errorMessage != null) {
    %>
        <h3 style="color: red;"><%= errorMessage %></h3>
    <%
        }
    %>

    <!-- List of Staff -->
    <h3>Staff List</h3>
    <table border="1">
        <tr>
            <th>Staff ID</th>
            <th>Full Name</th>
            <th>Email</th>
            <th>Phone Number</th>
            <th>Username</th>
            <th>Actions</th>
            <th>Role</th>
        </tr>
        <%
            List<Staff> staffList = (List<Staff>) request.getAttribute("staffList");
            if (staffList != null && !staffList.isEmpty()) {
                for (Staff staff : staffList) {
        %>
        <tr>
            <td><%= staff.getStaffId() %></td>
            <td><%= staff.getFullName() %></td>
            <td><%= staff.getStaffRole() %></td>
            <td><%= staff.getEmail() %></td>
            <td><%= staff.getPhoneNumber() %></td>
            <td><%= staff.getUsername() %></td>
            <td>
                <form action="StaffServlet" method="post" style="display:inline;">
                    <input type="hidden" name="action" value="editStaff">
                    <input type="hidden" name="staffId" value="<%= staff.getStaffId() %>">
                    Full Name: <input type="text" name="fullName" value="<%= staff.getFullName() %>"><br>
                    Email: <input type="email" name="email" value="<%= staff.getEmail() %>"><br>
                    Phone Number: <input type="text" name="phoneNumber" value="<%= staff.getPhoneNumber() %>"><br>
                    Role: <input type="text" name="staffRole" value="<%= staff.getStaffRole() %>"><br>
                    Username: <input type="text" name="username" value="<%= staff.getUsername() %>"><br>
                    <button type="submit">Edit</button>
                </form>
                    <form action="StaffServlet" method="post" style="display:inline;">
                        <input type="hidden" name="action" value="deleteStaff">
                        <input type="hidden" name="staffId" value="<%= staff.getStaffId() %>">
                        <button type="submit">Delete</button>
                    </form>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="6">No staff records found.</td>
        </tr>
        <%
            }
        %>
    </table>
</body>
</html>
