<%-- 
    Document   : manage-activities
    Created on : Jan 20, 2025, 9:23:35 AM
    Author     : User
--%>

<%@page import="java.util.List"%>
<%@page import="model.Activity"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Activities</title>
    <style>
        /* General Styling */
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
            color: #333;
            margin: 0;
            padding: 0;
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
        }

        table tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        table tr:hover {
            background-color: #f1f1f1;
        }

        form {
            margin: 20px auto;
            text-align: center;
        }

        input, button {
            margin: 5px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 14px;
            align:center;
        }

        button {
            background-color: #3498db;
            color: white;
            border: none;
            cursor: pointer;
        }

        button:hover {
            background-color: #2980b9;
        }

        .btn {
            display: inline-block;
            margin: 10px;
            padding: 10px 20px;
            color: white;
            background-color: #27ae60;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .btn:hover {
            background-color: #1e8449;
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
            border-radius: 4px;
            font-size: 14px;
        }

        .popup-form button {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .popup-form button[type="submit"] {
            background-color: #3498db;
            color: white;
        }

        .popup-form button[type="submit"]:hover {
            background-color: #2980b9;
        }

        .popup-form .btn {
            background-color: #27ae60;
            color: white;
        }

        .popup-form .btn:hover {
            background-color: #1e8449;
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

    <h1>Manage Activities</h1>

    <!-- SweetAlert2 Notifications -->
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
                window.location.href = 'StaffServlet?action=listActivities';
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

    <!-- Search Activity -->
    <form action="StaffServlet" method="get">
        <input type="hidden" name="action" value="searchActivity">
        <input type="text" name="activityId" placeholder="Enter Activity ID">
        <button type="submit">Search</button>
        <a href="StaffServlet?action=listActivities">
            <button type="button" style="background-color: #3498db; color: white;">Reset</button>
        </a>
    </form>

    <!-- Add Activity Button -->
    <div style="text-align: right; margin-right: 5%; margin-top: 10px;">
         <button class="btn" onclick="openPopup('addActivityPopup')">Add New Activity</button>
    </div>
   

    <!-- Add Activity Popup -->
    <div class="popup-overlay" id="popupOverlay"></div>
    <div class="popup-form" id="addActivityPopup">
        <h3>Add New Activity</h3>
        <form action="StaffServlet" method="post">
            <input type="hidden" name="action" value="addActivity">
            <input type="text" name="name" placeholder="Name" required>
            <input type="text" name="description" placeholder="Description" required>
            <input type="text" name="adultPrice" placeholder="Adult Price" required>
            <input type="text" name="kidPrice" placeholder="Kid Price" required>
            <input type="text" name="seniorPrice" placeholder="Senior Price" required>
            <button type="submit">Add Activity</button>
        </form>
        <button class="btn" onclick="closePopup()">Close</button>
    </div>

    <!-- Activity List -->
    <table>
        <thead>
            <tr>
                <th>Activity ID</th>
                <th>Name</th>
                <th>Description</th>
                <th>Adult Price</th>
                <th>Kid Price</th>
                <th>Senior Price</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Activity> activityList = (List<Activity>) request.getAttribute("activityList");
                if (activityList != null) {
                    for (Activity activity : activityList) {
            %>
            <tr>
                <td><%= activity.getActivityId() %></td>
                <td><%= activity.getName() %></td>
                <td><%= activity.getDescription() %></td>
                <td><%= activity.getAdultPrice() %></td>
                <td><%= activity.getKidPrice() %></td>
                <td><%= activity.getSeniorPrice() %></td>
                <td>
                    <button class="btn" onclick="openEditPopup('<%= activity.getActivityId() %>', '<%= activity.getName() %>', '<%= activity.getDescription() %>', '<%= activity.getAdultPrice() %>', '<%= activity.getKidPrice() %>', '<%= activity.getSeniorPrice() %>')">Edit</button>
                    <form action="StaffServlet" method="post" style="display:inline;" onsubmit="confirmDelete(event, this);">
                        <input type="hidden" name="action" value="deleteActivity">
                        <input type="hidden" name="activityId" value="<%= activity.getActivityId() %>">
                        <button type="submit" class="btn" style="background-color: #e74c3c;">Delete</button>
                    </form>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="7">No activities found.</td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>

    <!-- Edit Activity Popup -->
    <div class="popup-form" id="editActivityPopup">
        <h3>Edit Activity</h3>
        <form action="StaffServlet" method="post">
            <input type="hidden" name="action" value="editActivity">
            <input type="hidden" name="activityId" id="editActivityId">
            <input type="text" name="name" id="editName" required>
            <input type="text" name="description" id="editDescription" required>
            <input type="text" name="adultPrice" id="editAdultPrice" required>
            <input type="text" name="kidPrice" id="editKidPrice" required>
            <input type="text" name="seniorPrice" id="editSeniorPrice" required>
            <button type="submit">Save Changes</button>
        </form>
        <button class="btn" onclick="closePopup()">Close</button>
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

        function openEditPopup(id, name, description, adultPrice, kidPrice, seniorPrice) {
            openPopup('editActivityPopup');
            document.getElementById('editActivityId').value = id;
            document.getElementById('editName').value = name;
            document.getElementById('editDescription').value = description;
            document.getElementById('editAdultPrice').value = adultPrice;
            document.getElementById('editKidPrice').value = kidPrice;
            document.getElementById('editSeniorPrice').value = seniorPrice;
        }
    </script>
</body>
</html>