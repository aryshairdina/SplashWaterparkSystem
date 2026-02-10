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
    <style>
        /* General Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            color: #333;
        }

        /* Header Styling */
        .header {
            background-color: #0077be;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        .header h1 {
            color: white;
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

        h1, h3 {
            text-align: center;
            color: #2c3e50;
            margin-top: 20px;
        }

        /* Button Styling */
        button {
            padding: 10px 15px;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button[type="submit"] {
            background-color: #3498db;
        }

        button[type="submit"]:hover {
            background-color: #2980b9;
        }

        button[type="button"], .btn {
            background-color: #27ae60;
            color: white;
        }

        button[type="button"]:hover, .btn:hover {
            background-color: #1e8449;
        }

        /* Form and Table Styling */
        form {
            text-align: center;
            margin: 20px 0;
        }

        input {
            padding: 10px;
            margin: 5px;
            border: 1px solid #ccc;
            border-radius: 5px;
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
            background-color: #3498db;
            color: white;
        }

        table tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        table tr:hover {
            background-color: #f1f1f1;
        }

        .popup-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            z-index: 999;
        }

        .popup-form {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            z-index: 1000;
            width: 400px;
        }

        .popup-form h3 {
            text-align: center;
            margin-bottom: 20px;
            color: #2c3e50;
        }

        .popup-form input {
            display: block;
            width: 90%;
            margin: 10px auto;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .popup-form button {
            width: 90%;
            margin: 10px auto;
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

    <h1>Manage Staff</h1>

    <!-- SweetAlert2 Notification -->
    <script>
        const urlParams = new URLSearchParams(window.location.search);
        const successMessage = urlParams.get('successMessage');
        if (successMessage) {
            Swal.fire({
                title: 'Success!',
                text: successMessage,
                icon: 'success',
                confirmButtonColor: '#27ae60',
            }).then(() => {
                window.location.href = 'StaffServlet?action=listStaff';
            });
        }

        function confirmDelete(event, form) {
            event.preventDefault();
            Swal.fire({
                title: 'Are you sure?',
                text: "This action cannot be undone.",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#e74c3c',
                cancelButtonColor: '#2980b9',
                confirmButtonText: 'Yes, delete it!'
            }).then((result) => {
                if (result.isConfirmed) {
                    form.submit();
                }
            });
        }
    </script>

    <!-- Add Staff Popup -->
    <div class="popup-overlay" id="popupOverlay"></div>
    <div class="popup-form" id="addStaffPopup">
    <h3>Add New Staff</h3>
    <form action="StaffServlet" method="post">
        <input type="hidden" name="action" value="addStaff">
        Full Name: <input type="text" name="fullName" required>
        Email: <input type="email" name="email" required>
        Phone Number: <input type="text" name="phoneNumber" required>
        Username: <input type="text" name="username" required>
        Password: <input type="password" name="password" required>
        Staff Role: <input type="text" name="staffRole" required>
        
        <!-- Buttons -->
        <div class="button-container">
            <button type="submit" style="background-color: #3498db;">Add Staff</button>
            <button type="button" class="btn" onclick="closePopup()">Close</button>
        </div>
    </form>
</div>

    <!-- Search Staff -->
    <form action="StaffServlet" method="get">
        <input type="hidden" name="action" value="searchStaff">
        Staff ID: <input type="text" name="staffId">
        <button type="submit">Search</button>
        <a href="StaffServlet?action=listStaff"><button type="button" style="background-color: #3498db; color: white;">Reset</button></a>
    </form>

    <!-- Add Staff Button -->
    <div style="text-align: right; margin-right: 5%; margin-top: 10px;">
        <button class="btn" onclick="openPopup('addStaffPopup')">Add New Staff</button>
    </div>

    <!-- Staff List -->
    <table>
        <tr>
            <th>Staff ID</th>
            <th>Full Name</th>
            <th>Email</th>
            <th>Phone Number</th>
            <th>Username</th>
            <th>Role</th>
            <th>Actions</th>
        </tr>
        <%
            List<Staff> staffList = (List<Staff>) request.getAttribute("staffList");
            if (staffList != null && !staffList.isEmpty()) {
                for (Staff staff : staffList) {
        %>
        <tr>
            <td><%= staff.getStaffId() %></td>
            <td><%= staff.getFullName() %></td>
            <td><%= staff.getEmail() %></td>
            <td><%= staff.getPhoneNumber() %></td>
            <td><%= staff.getUsername() %></td>
            <td><%= staff.getStaffRole() %></td>
            <td>
                <button class="btn" onclick="openEditPopup('<%= staff.getStaffId() %>', '<%= staff.getFullName() %>', '<%= staff.getEmail() %>', '<%= staff.getPhoneNumber() %>', '<%= staff.getStaffRole() %>', '<%= staff.getUsername() %>')">Edit</button>
                <form action="StaffServlet" method="post" style="display:inline;" onsubmit="confirmDelete(event, this);">
                    <input type="hidden" name="action" value="deleteStaff">
                    <input type="hidden" name="staffId" value="<%= staff.getStaffId() %>">
                    <button type="submit" class="btn" style="background-color: #e74c3c;">Delete</button>
                </form>
            </td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="7">No staff records found.</td>
        </tr>
        <%
            }
        %>
    </table>

    <div class="popup-form" id="editStaffPopup">
    <h3>Edit Staff</h3>
    <form action="StaffServlet" method="post">
        <input type="hidden" name="action" value="editStaff">
        <input type="hidden" name="staffId" id="editStaffId">

        <!-- Form fields -->
        Full Name: <input type="text" name="fullName" id="editFullName" required>
        Email: <input type="email" name="email" id="editEmail" required>
        Phone Number: <input type="text" name="phoneNumber" id="editPhoneNumber" required>
        Role: <input type="text" name="staffRole" id="editRole" required>
        Username: <input type="text" name="username" id="editUsername" required>

        <!-- Button Container -->
        <div class="button-container">
            <button type="submit" style="background-color: #3498db;">Save Changes</button>
            <button type="button" class="btn" onclick="closePopup()">Close</button>
        </div>
    </form>
</div>


    <script>
        function openPopup(popupId) {
            document.getElementById('popupOverlay').style.display = 'block';
            document.getElementById(popupId).style.display = 'block';
        }

        function closePopup() {
            document.getElementById('popupOverlay').style.display = 'none';
            document.querySelectorAll('.popup-form').forEach(popup => popup.style.display = 'none');
        }

        function openEditPopup(id, fullName, email, phoneNumber, role, username) {
            openPopup('editStaffPopup');
            document.getElementById('editStaffId').value = id;
            document.getElementById('editFullName').value = fullName;
            document.getElementById('editEmail').value = email;
            document.getElementById('editPhoneNumber').value = phoneNumber;
            document.getElementById('editRole').value = role;
            document.getElementById('editUsername').value = username;
        }
    </script>
</body>
</html>