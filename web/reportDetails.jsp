<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Report Details</title>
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

            .print-btn {
                background-color: #5cb85c;
                color: white;
                border: none;
                padding: 10px 15px;
                border-radius: 5px;
                font-size: 16px;
                cursor: pointer;
            }

            .print-btn:hover {
                background-color: #4cae4c;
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
        </style>
    </head>
    <body>
        <div class="header">
            <h1>Report Details</h1>
            <a href="staff-dashboard.jsp" class="back-btn">Back</a>
        </div>
        <div class="container">
            <% 
                String reportId = request.getParameter("report_id");
                Connection conn = null;
                PreparedStatement stmt = null;
                ResultSet rs = null;
                String query = "";
                String reportTitle = "";

                try {
                    Class.forName("org.apache.derby.jdbc.ClientDriver");
                    conn = DriverManager.getConnection("jdbc:derby://localhost:1527/splash_waterpark", "app", "app");

                    if ("TICKET_SALES".equals(reportId)) {
                        reportTitle = "Ticket Sales Report";
                        query = "SELECT tickettype, SUM(adult_quantity) AS total_adult, " +
                                "SUM(kid_quantity) AS total_kid, SUM(senior_quantity) AS total_senior, " +
                                "SUM(totalamount) AS total_revenue FROM TICKET GROUP BY tickettype";
                    } else if ("BOOKING_STATS".equals(reportId)) {
                        reportTitle = "Booking Statistics Report";
                        query = "SELECT status, COUNT(*) AS total_bookings, SUM(totalamount) AS total_revenue " +
                                "FROM BOOKING GROUP BY status";
                    } else if ("STAFF_ACTIVITY".equals(reportId)) {
                        reportTitle = "Staff Activity Report";
                        query = "SELECT S.fullname, COUNT(DISTINCT SB.bookingid) AS bookings_handled, " +
                                "COUNT(DISTINCT ST.ticketid) AS tickets_handled " +
                                "FROM STAFF S " +
                                "LEFT JOIN STAFF_BOOKING SB ON S.staffid = SB.staffid " +
                                "LEFT JOIN STAFF_TICKET ST ON S.staffid = ST.staffid " +
                                "GROUP BY S.fullname";
                    }

                    if (!query.isEmpty()) {
                        stmt = conn.prepareStatement(query);
                        rs = stmt.executeQuery();
                    }
            %>

            <h2><%= reportTitle %></h2>

            <table class="report-table">
                <thead>
                    <tr>
                        <% 
                            if ("TICKET_SALES".equals(reportId)) { %>
                                <th>Ticket Type</th>
                                <th>Total Adult Tickets</th>
                                <th>Total Kid Tickets</th>
                                <th>Total Senior Tickets</th>
                                <th>Total Revenue</th>
                        <% } else if ("BOOKING_STATS".equals(reportId)) { %>
                                <th>Status</th>
                                <th>Total Bookings</th>
                                <th>Total Revenue</th>
                        <% } else if ("STAFF_ACTIVITY".equals(reportId)) { %>
                                <th>Staff Name</th>
                                <th>Bookings Handled</th>
                                <th>Tickets Handled</th>
                        <% } %>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        while (rs != null && rs.next()) { 
                            if ("TICKET_SALES".equals(reportId)) { %>
                                <tr>
                                    <td><%= rs.getString("tickettype") %></td>
                                    <td><%= rs.getInt("total_adult") %></td>
                                    <td><%= rs.getInt("total_kid") %></td>
                                    <td><%= rs.getInt("total_senior") %></td>
                                    <td>RM <%= rs.getDouble("total_revenue") %></td>
                                </tr>
                        <% } else if ("BOOKING_STATS".equals(reportId)) { %>
                                <tr>
                                    <td><%= rs.getString("status") %></td>
                                    <td><%= rs.getInt("total_bookings") %></td>
                                    <td>RM <%= rs.getDouble("total_revenue") %></td>
                                </tr>
                        <% } else if ("STAFF_ACTIVITY".equals(reportId)) { %>
                                <tr>
                                    <td><%= rs.getString("fullname") %></td>
                                    <td><%= rs.getInt("bookings_handled") %></td>
                                    <td><%= rs.getInt("tickets_handled") %></td>
                                </tr>
                        <% } 
                        }
                    %>
                </tbody>
            </table>
            
            <br><br>
            <button class="print-btn" onclick="window.print()">Print Report</button>
            <% 
                } catch (Exception e) {
                    out.println("<p>Error: " + e.getMessage() + "</p>");
                } finally {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (conn != null) conn.close();
                }
            %>
        </div>
    </body>
</html>
