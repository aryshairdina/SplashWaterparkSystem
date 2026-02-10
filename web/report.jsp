<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>View Report - Staff</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f5f8fc;
                margin: 0;
                padding: 0;
            }

            .header {
                background-color: #0077be;
                color: white;
                padding: 15px 20px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .header h1 {
                margin: 0;
                font-size: 24px;
            }

            .back-btn {
                background-color: #ff5722;
                color: white;
                border: none;
                padding: 10px 15px;
                text-decoration: none;
                border-radius: 5px;
                font-size: 16px;
            }

            .back-btn:hover {
                background-color: #ec971f;
            }

            .container {
                padding: 20px;
            }

            .report-table {
                width: 100%;
                border-collapse: collapse;
                background-color: white;
                border: 1px solid #ddd;
                box-shadow: 0px 2px 5px rgba(0, 0, 0, 0.1);
            }

            .report-table th, .report-table td {
                border: 1px solid #ddd;
                padding: 12px;
                text-align: left;
            }

            .report-table th {
                background-color: #0077be;
                color: white;
                font-weight: bold;
            }

            .report-table tr:nth-child(even) {
                background-color: #f9f9f9;
            }

            .report-table .view-btn {
                background-color: #007bff;
                color: white;
                border: none;
                padding: 5px 10px;
                border-radius: 5px;
                text-decoration: none;
                font-size: 14px;
                text-align: center;
                display: inline-block;
            }

            .report-table .view-btn:hover {
                background-color: #0056b3;
            }
        </style>
    </head>
    <body>
        <!-- Header -->
        <div class="header">
            <h1>View Report - Staff</h1>
            <a href="staff-dashboard.jsp" class="back-btn">Back</a>
        </div>

        <!-- Content Container -->
        <div class="container">
            <!-- Report Table -->
            <table class="report-table">
                <thead>
                    <tr>
                        <th>No.</th>
                        <th>Report Name</th>
                        <th>Details</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        // Static list of the three required reports
                        String[] reportNames = { 
                            "Ticket Sales Report", 
                            "Booking Statistics Report", 
                            "Staff Activity Report" 
                        };

                        String[] reportIds = { 
                            "TICKET_SALES", 
                            "BOOKING_STATS", 
                            "STAFF_ACTIVITY" 
                        };

                        for (int i = 0; i < reportNames.length; i++) {
                    %>
                    <tr>
                        <td><%= i + 1 %>.</td>
                        <td><%= reportNames[i] %></td>
                        <td><a href="reportDetails.jsp?report_id=<%= reportIds[i] %>" class="view-btn">View Details</a></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </body>
</html>
