package controller;

import dao.ActivityDAO;
import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;
import dao.BookingDAO;
import dao.StaffDAO;
import dao.StaffLogDAO;
import dao.TicketDAO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Arrays;
import model.Activity;
import model.Booking;
import model.Staff;
import model.StaffLog;
import model.Ticket;

public class StaffServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
         if ("activateBooking".equals(action)) {
        activateBooking(request, response);
    } else if ("login".equals(action)) {
        loginStaff(request, response);
    } else if ("updateTicket".equals(action)) {
        updateTicket(request, response);
    } else if ("updateBooking".equals(action)) { // Add case for updateBooking
        updateBooking(request, response);
    } else if ("returnBooking".equals(action)) {
    returnBooking(request, response);
    } else if ("addStaff".equals(action)) {
            addStaff(request, response);
        } else if ("editStaff".equals(action)) {
            editStaff(request, response);
        }else if ("addActivity".equals(action)) {
            addActivity(request, response);
        } else if ("editActivity".equals(action)) {
            editActivity(request, response);
        } else if ("deleteActivity".equals(action)) {
            deleteActivity(request, response);
        } else if ("deleteStaff".equals(action)) {
            deleteStaff(request, response);
        }else {
        response.getWriter().println("Unknown action: " + action); // Debug unknown actions
    }
}

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
         if ("viewLogs".equals(action)) {
        viewStaffLogs(request, response);
    } else if ("viewBookings".equals(action)) {
        viewAllBookings(request, response);
    } else if ("viewTickets".equals(action)) {
        viewAllTickets(request, response);
    } else if ("viewTicketDetails".equals(action)) {
        viewTicketDetails(request, response);
    } else if ("printTicket".equals(action)) {
        printTicket(request, response);
    } else if ("searchTicket".equals(action)) {
    searchTicket(request, response);
    } else if ("searchBooking".equals(action)) {
    searchBooking(request, response);
    } else if ("listStaff".equals(action)) {
            listStaff(request, response);
        } else if ("searchStaff".equals(action)) {
            searchStaff(request, response);
        } else if ("listActivities".equals(action)) {
            listActivities(request, response);
        } else if ("searchActivity".equals(action)) {
            searchActivity(request, response);
        } else if ("viewAllStaffLogs".equals(action)) {
            viewAllStaffLogs (request, response);
        } else {
        response.getWriter().println("Unknown action: " + action); // Unknown action message
    }
}
    
    private void loginStaff(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    System.out.println("Attempting login for username: " + username);

    try {
        int staffId = getStaffIdByUsername(username, password);
        if (staffId != -1) {
            HttpSession session = request.getSession();
            session.setAttribute("currentStaff", username);
            session.setAttribute("staffId", staffId);
            response.sendRedirect("staff-dashboard.jsp");
        } else {
            request.setAttribute("error", "Invalid username or password!");
            request.getRequestDispatcher("staff-login.jsp").forward(request, response);
        }
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "An error occurred during login. Please try again.");
        request.getRequestDispatcher("staff-login.jsp").forward(request, response);
    }
}

    private void viewStaffLogs(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer staffId = (Integer) session.getAttribute("staffId");

        if (staffId == null) {
            response.sendRedirect("staff-login.jsp");
            return;
        }

        try {
            StaffLogDAO logDAO = new StaffLogDAO();
            List<StaffLog> logs = logDAO.getStaffLogs(staffId);
            request.setAttribute("logs", logs);
            request.getRequestDispatcher("staff-logs.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void viewAllBookings(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    try {
        BookingDAO bookingDAO = new BookingDAO();
        List<Booking> bookings = bookingDAO.getAllBookings();
        System.out.println("Bookings retrieved in servlet: " + bookings.size());
        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("staff-view-bookings.jsp").forward(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Unable to retrieve bookings.");
        request.getRequestDispatcher("staff-view-booking.jsp").forward(request, response);
    }
}


private void viewAllTickets(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    try {
        TicketDAO ticketDAO = new TicketDAO();
        List<Ticket> tickets = ticketDAO.getAllTickets();
        System.out.println("Tickets retrieved in servlet: " + tickets.size());
        request.setAttribute("tickets", tickets);
        request.getRequestDispatcher("staff-view-tickets.jsp").forward(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Unable to retrieve tickets.");
        request.getRequestDispatcher("staff-view-tickets.jsp").forward(request, response);
    }
}


    private int getStaffIdByUsername(String username, String password) throws Exception {
    String sql = "SELECT staffid FROM STAFF WHERE username = ? AND password = ?";
    try (Connection conn = model.DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, username);
        stmt.setString(2, password);
        ResultSet rs = stmt.executeQuery();
        if (rs.next()) {
            return rs.getInt("staffid");
        }
    }
    return -1;
}
    
    private void viewTicketDetails(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    try {
        int ticketId = Integer.parseInt(request.getParameter("ticketId"));
        System.out.println("Received ticketId: " + ticketId); // Debug log

        TicketDAO ticketDAO = new TicketDAO();
        Ticket ticket = ticketDAO.getTicketById(ticketId);
        
        if (ticket != null) {
            System.out.println("Ticket found: " + ticket.getTicketId()); // Debug log
            request.setAttribute("ticket", ticket);
            request.getRequestDispatcher("ticket-details.jsp").forward(request, response);
        } else {
            System.out.println("No ticket found for ID: " + ticketId); // Debug log
            response.getWriter().println("No ticket found.");
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.getWriter().println("Error: " + e.getMessage());
    }
}

    
    private void updateTicket(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    try {
        int ticketId = Integer.parseInt(request.getParameter("ticketId"));
        String visitDate = request.getParameter("visitDate");
        String ticketType = request.getParameter("ticketType");
        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        String paymentMethod = request.getParameter("paymentMethod");
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phoneNumber = request.getParameter("phoneNumber");

        HttpSession session = request.getSession();
        Integer staffId = (Integer) session.getAttribute("staffId");
        if (staffId == null) {
            response.sendRedirect("staff-login.jsp");
            return;
        }

        Ticket ticket = new Ticket();
        ticket.setTicketId(ticketId);
        ticket.setVisitDate(visitDate);
        ticket.setTicketType(ticketType);
        ticket.setTotalAmount(totalAmount);
        ticket.setPaymentMethod(paymentMethod);
        ticket.setFullName(fullName);
        ticket.setEmail(email);
        ticket.setPhoneNumber(phoneNumber);

        TicketDAO ticketDAO = new TicketDAO();
        boolean updated = ticketDAO.updateTicket(ticket);

        if (updated) {
            // Log the edit in STAFF_TICKET
            StaffLogDAO logDAO = new StaffLogDAO();
            logDAO.insertStaffLogForTicket(staffId, ticketId, "Edit Ticket");

            response.sendRedirect("ticket-details.jsp?ticketId=" + ticketId + "&successMessage=Ticket successfully updated!");

        } else {
            System.out.println("Failed to update ticket"); // Debug log
            request.setAttribute("error", "Failed to update ticket.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Invalid input data.");
        request.getRequestDispatcher("error.jsp").forward(request, response);
    }
}


    
    private void printTicket(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    try {
        int ticketId = Integer.parseInt(request.getParameter("ticketId"));
        TicketDAO ticketDAO = new TicketDAO();
        Ticket ticket = ticketDAO.getTicketById(ticketId);

        if (ticket != null) {
            request.setAttribute("ticket", ticket);
            request.getRequestDispatcher("print-ticket.jsp").forward(request, response);
        } else {
            response.getWriter().println("No ticket found for the provided ID.");
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.getWriter().println("An error occurred while fetching the ticket details.");
    }
}
    
    private void searchTicket(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    try {
        String ticketIdParam = request.getParameter("ticketId");

        // If ticketId is empty, redirect to view all tickets
        if (ticketIdParam == null || ticketIdParam.trim().isEmpty()) {
            response.sendRedirect("StaffServlet?action=viewTickets");
            return;
        }

        int ticketId = Integer.parseInt(ticketIdParam);

        TicketDAO ticketDAO = new TicketDAO();
        Ticket ticket = ticketDAO.getTicketById(ticketId);

        // If ticket exists, show it; otherwise, forward an empty list
        if (ticket != null) {
            request.setAttribute("tickets", Arrays.asList(ticket));
        } else {
            request.setAttribute("tickets", new ArrayList<>()); // Empty list
            request.setAttribute("errorMessage", "No ticket found with ID: " + ticketId);
        }

        request.getRequestDispatcher("staff-view-tickets.jsp").forward(request, response);
    } catch (NumberFormatException e) {
        request.setAttribute("errorMessage", "Invalid Ticket ID format.");
        request.setAttribute("tickets", new ArrayList<>());
        request.getRequestDispatcher("staff-view-tickets.jsp").forward(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("errorMessage", "An error occurred while searching for the ticket.");
        request.setAttribute("tickets", new ArrayList<>());
        request.getRequestDispatcher("staff-view-tickets.jsp").forward(request, response);
    }
}
    
    private void activateBooking(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int bookingId = Integer.parseInt(request.getParameter("bookingId"));

    try {
        BookingDAO bookingDAO = new BookingDAO();
        boolean isActivated = bookingDAO.activateBooking(bookingId);

        if (isActivated) {
            request.setAttribute("message", "Booking activated successfully!");
        } else {
            request.setAttribute("error", "Failed to activate booking.");
        }

        // Redirect back to view bookings
        viewAllBookings(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "An error occurred while activating the booking.");
        request.getRequestDispatcher("staff-view-bookings.jsp").forward(request, response);
    }
}
    
    private void updateBooking(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    System.out.println("updateBooking method triggered"); // Debugging log

    try {
        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        String status = request.getParameter("status");
        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
        String paymentMethod = request.getParameter("paymentMethod");
        String amenitiesType = request.getParameter("amenitiesType");
        String visitDate = request.getParameter("visitDate");

        HttpSession session = request.getSession();
        Integer staffId = (Integer) session.getAttribute("staffId");
        if (staffId == null) {
            response.sendRedirect("staff-login.jsp");
            return;
        }

        Booking booking = new Booking();
        booking.setBookingId(bookingId);
        booking.setStatus(status);
        booking.setTotalAmount(totalAmount);
        booking.setPaymentMethod(paymentMethod);
        booking.setAmenitiesType(amenitiesType);
        booking.setVisitDate(visitDate);

        BookingDAO bookingDAO = new BookingDAO();
        boolean updated = bookingDAO.updateBooking(booking);

        if (updated) {
            // Log the edit in STAFF_BOOKING
            StaffLogDAO logDAO = new StaffLogDAO();
            logDAO.insertStaffLog(staffId, bookingId, "Edit Booking");

            // Redirect to manage-booking.jsp with a success message
            response.sendRedirect("manage-booking.jsp?bookingId=" + bookingId + "&successMessage=Booking successfully updated!");
        } else {
            System.out.println("Failed to update booking"); // Debug log
            request.setAttribute("error", "Failed to update booking.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Invalid input data.");
        request.getRequestDispatcher("error.jsp").forward(request, response);
    }
}


    private void returnBooking(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int bookingId = Integer.parseInt(request.getParameter("bookingId"));

    try {
        BookingDAO bookingDAO = new BookingDAO();
        boolean isReturned = bookingDAO.returnBooking(bookingId);

        if (isReturned) {
            request.setAttribute("message", "Booking returned successfully!");
        } else {
            request.setAttribute("error", "Failed to return booking.");
        }

        // Redirect back to view bookings
        viewAllBookings(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "An error occurred while returning the booking.");
        request.getRequestDispatcher("staff-view-bookings.jsp").forward(request, response);
    }
}
    
    private void searchBooking(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String bookingIdParam = request.getParameter("bookingId");

            // If bookingId is empty, redirect to view all bookings
            if (bookingIdParam == null || bookingIdParam.trim().isEmpty()) {
                response.sendRedirect("StaffServlet?action=viewBookings");
                return;
            }

            int bookingId = Integer.parseInt(bookingIdParam);

            BookingDAO bookingDAO = new BookingDAO();
            Booking booking = bookingDAO.getBookingById(bookingId);

            // If booking exists, show it; otherwise, forward an empty list
            if (booking != null) {
                request.setAttribute("bookings", Arrays.asList(booking));
            } else {
                request.setAttribute("bookings", new ArrayList<>()); // Empty list
                request.setAttribute("errorMessage", "No booking found with ID: " + bookingId);
            }

            request.getRequestDispatcher("staff-view-bookings.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage", "Invalid Booking ID format.");
            request.setAttribute("bookings", new ArrayList<>());
            request.getRequestDispatcher("staff-view-bookings.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while searching for the booking.");
            request.setAttribute("bookings", new ArrayList<>());
            request.getRequestDispatcher("staff-view-bookings.jsp").forward(request, response);
        }
    }
    
    private void addStaff(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String fullName = request.getParameter("fullName");
    String email = request.getParameter("email");
    String phoneNumber = request.getParameter("phoneNumber");
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String staffRole = request.getParameter("staffRole"); // New field

    Staff staff = new Staff();
    staff.setFullName(fullName);
    staff.setEmail(email);
    staff.setPhoneNumber(phoneNumber);
    staff.setUsername(username);
    staff.setPassword(password);
    staff.setStaffRole(staffRole); // New field

    StaffDAO staffDAO = new StaffDAO();
    try {
        boolean success = staffDAO.addStaff(staff);
        if (success) {
            // After successfully adding or editing a staff member
            response.sendRedirect("StaffServlet?action=listStaff&successMessage=Staff successfully added!");

        } else {
            request.setAttribute("error", "Failed to add new staff.");
            request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
        }
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "An error occurred while adding staff.");
        request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
    }
}


    private void listStaff(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        StaffDAO staffDAO = new StaffDAO();
        try {
            List<Staff> staffList = staffDAO.getAllStaff();
            request.setAttribute("staffList", staffList);
            request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to retrieve staff list.");
            request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
        }
    }

    private void searchStaff(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String staffIdStr = request.getParameter("staffId");

    try {
        StaffDAO staffDAO = new StaffDAO();

        // If no ID is provided, return the full staff list
        if (staffIdStr == null || staffIdStr.trim().isEmpty()) {
            List<Staff> staffList = staffDAO.getAllStaff();
            request.setAttribute("staffList", staffList);
        } else {
            // Parse ID and filter staff
            int staffId = Integer.parseInt(staffIdStr);
            Staff staff = staffDAO.getStaffById(staffId);

            if (staff != null) {
                // Add the single result to a list to reuse the existing list structure
                request.setAttribute("staffList", Arrays.asList(staff));
            } else {
                // If no match, set an empty list and error message
                request.setAttribute("staffList", new ArrayList<>());
                request.setAttribute("errorMessage", "No staff found with ID: " + staffId);
            }
        }

        request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
    } catch (NumberFormatException e) {
        request.setAttribute("errorMessage", "Invalid Staff ID format.");
        request.setAttribute("staffList", new ArrayList<>());
        request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("errorMessage", "An error occurred while searching for staff.");
        request.setAttribute("staffList", new ArrayList<>());
        request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
    }
}



    private void editStaff(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int staffId = Integer.parseInt(request.getParameter("staffId"));
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phoneNumber = request.getParameter("phoneNumber");
        String username = request.getParameter("username");
        String staffRole = request.getParameter("staffRole");

        Staff staff = new Staff();
        staff.setStaffId(staffId);
        staff.setFullName(fullName);
        staff.setEmail(email);
        staff.setPhoneNumber(phoneNumber);
        staff.setUsername(username);
        staff.setStaffRole(staffRole);

        StaffDAO staffDAO = new StaffDAO();
        try {
            boolean success = staffDAO.updateStaff(staff);
            if (success) {
                // After successfully adding or editing a staff member
                response.sendRedirect("StaffServlet?action=listStaff&successMessage=Staff successfully added!");

            } else {
                request.setAttribute("error", "Failed to update staff.");
                request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred while updating staff.");
            request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
        }
    }
    
    private void deleteStaff(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int staffId = Integer.parseInt(request.getParameter("staffId"));

    StaffDAO staffDAO = new StaffDAO();
    try {
        boolean success = staffDAO.deleteStaff(staffId);
        if (success) {
            response.sendRedirect("StaffServlet?action=listStaff");
        } else {
            request.setAttribute("error", "Failed to delete staff.");
            request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
        }
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "An error occurred while deleting staff.");
        request.getRequestDispatcher("manage-staff.jsp").forward(request, response);
    }
}
    
    private void addActivity(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String name = request.getParameter("name");
    String description = request.getParameter("description");
    double adultPrice = Double.parseDouble(request.getParameter("adultPrice"));
    double kidPrice = Double.parseDouble(request.getParameter("kidPrice"));
    double seniorPrice = Double.parseDouble(request.getParameter("seniorPrice"));

    Activity activity = new Activity();
    activity.setName(name);
    activity.setDescription(description);
    activity.setAdultPrice(adultPrice);
    activity.setKidPrice(kidPrice);
    activity.setSeniorPrice(seniorPrice);

    ActivityDAO activityDAO = new ActivityDAO();
    try {
        boolean success = activityDAO.addActivity(activity);
        if (success) {
            response.sendRedirect("StaffServlet?action=listActivities&successMessage=Activity successfully added!");
        } else {
            request.setAttribute("error", "Failed to add activity.");
            request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
        }
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "An error occurred while adding activity.");
        request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
    }
}

    private void listActivities(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ActivityDAO activityDAO = new ActivityDAO();
        try {
            List<Activity> activityList = activityDAO.getAllActivities();
            request.setAttribute("activityList", activityList);
            request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to retrieve activities.");
            request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
        }
    }

    private void searchActivity(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String activityIdStr = request.getParameter("activityId");

    try {
        ActivityDAO activityDAO = new ActivityDAO();

        // If no ID is provided, return the full activity list
        if (activityIdStr == null || activityIdStr.trim().isEmpty()) {
            List<Activity> activityList = activityDAO.getAllActivities();
            request.setAttribute("activityList", activityList);
        } else {
            // Parse ID and search for activity
            int activityId = Integer.parseInt(activityIdStr);
            Activity activity = activityDAO.getActivityById(activityId);

            if (activity != null) {
                // Use Arrays.asList to create a list with one activity
                request.setAttribute("activityList", Arrays.asList(activity));
            } else {
                // Set an empty list and error message if no match is found
                request.setAttribute("activityList", new ArrayList<>());
                request.setAttribute("errorMessage", "No activity found with ID: " + activityId);
            }
        }

        request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
    } catch (NumberFormatException e) {
        request.setAttribute("errorMessage", "Invalid Activity ID format.");
        request.setAttribute("activityList", new ArrayList<>());
        request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("errorMessage", "An error occurred while searching for activity.");
        request.setAttribute("activityList", new ArrayList<>());
        request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
    }
}


    private void editActivity(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    int activityId = Integer.parseInt(request.getParameter("activityId"));
    String name = request.getParameter("name");
    String description = request.getParameter("description");
    double adultPrice = Double.parseDouble(request.getParameter("adultPrice"));
    double kidPrice = Double.parseDouble(request.getParameter("kidPrice"));
    double seniorPrice = Double.parseDouble(request.getParameter("seniorPrice"));

    Activity activity = new Activity();
    activity.setActivityId(activityId);
    activity.setName(name);
    activity.setDescription(description);
    activity.setAdultPrice(adultPrice);
    activity.setKidPrice(kidPrice);
    activity.setSeniorPrice(seniorPrice);

    ActivityDAO activityDAO = new ActivityDAO();
    try {
        boolean success = activityDAO.updateActivity(activity);
        if (success) {
            response.sendRedirect("StaffServlet?action=listActivities&successMessage=Activity successfully added!");
        } else {
            request.setAttribute("error", "Failed to update activity.");
            request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
        }
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "An error occurred while updating activity.");
        request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
    }
}

    private void deleteActivity(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int activityId = Integer.parseInt(request.getParameter("activityId"));

        ActivityDAO activityDAO = new ActivityDAO();
        try {
            boolean success = activityDAO.deleteActivity(activityId);
            if (success) {
                response.sendRedirect("StaffServlet?action=listActivities");
            } else {
                request.setAttribute("error", "Failed to delete activity.");
                request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred while deleting activity.");
            request.getRequestDispatcher("manage-activities.jsp").forward(request, response);
        }
    }
    
    private void viewAllStaffLogs(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    try {
        // Fetch logs for both bookings and tickets
        StaffLogDAO logDAO = new StaffLogDAO();
        List<String[]> staffBookingLogs = logDAO.getStaffBookingLogs();
        List<String[]> staffTicketLogs = logDAO.getStaffTicketLogs();

        // Set logs as request attributes
        request.setAttribute("staffBookingLogs", staffBookingLogs);
        request.setAttribute("staffTicketLogs", staffTicketLogs);

        // Forward to a new JSP for viewing staff logs
        request.getRequestDispatcher("staff-logs.jsp").forward(request, response);

    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "An error occurred while fetching staff logs.");
        request.getRequestDispatcher("error.jsp").forward(request, response);
    }
}

    
    
}
