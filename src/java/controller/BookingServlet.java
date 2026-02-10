package controller;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;
import dao.BookingDAO;
import model.Booking;
import model.user;

public class BookingServlet extends HttpServlet {
    private BookingDAO bookingDAO = new BookingDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("bookAmenity".equals(action)) {
            bookAmenity(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("upcoming-Bookings".equals(action)) {
            viewUpcomingBookings(request, response);
        }
    }

    private void bookAmenity(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    HttpSession session = request.getSession();
    user currentUser = (user) session.getAttribute("currentUser");

    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Fetch form data
    String visitDate = request.getParameter("visitDate");
    String amenitiesType = request.getParameter("amenitiesType");
    String totalAmountStr = request.getParameter("totalAmount");
    String paymentMethod = request.getParameter("paymentMethod");

    double totalAmount;
    try {
        totalAmount = Double.parseDouble(totalAmountStr);
    } catch (NumberFormatException e) {
        response.sendRedirect("book-amenities.jsp?status=error&message=Invalid total amount");
        return;
    }

    // Create booking object
    Booking booking = new Booking();
    booking.setUserId(currentUser.getUserId());
    booking.setBookingDate(LocalDate.now().toString());
    booking.setStatus("Pending");
    booking.setTotalAmount(totalAmount);
    booking.setPaymentMethod(paymentMethod);
    booking.setAmenitiesType(amenitiesType);
    booking.setVisitDate(visitDate);

    try {
        boolean isSuccess = bookingDAO.createBooking(booking);

        if (isSuccess) {
            response.sendRedirect("book-amenities.jsp?status=success&message=Booking created successfully!&redirect=customer-dashboard.jsp");
        } else {
            response.sendRedirect("book-amenities.jsp?status=error&message=Failed to create booking");
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("book-amenities.jsp?status=error&message=An unexpected error occurred");
    }
}

    private void viewUpcomingBookings(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    HttpSession session = request.getSession();
    user currentUser = (user) session.getAttribute("currentUser");

    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    try {
        List<Booking> bookings = bookingDAO.getUpcomingBookings(currentUser.getUserId());
        System.out.println("Bookings found: " + (bookings != null ? bookings.size() : "null"));

        if (bookings.isEmpty()) {
            request.setAttribute("message", "No upcoming bookings found.");
        }

        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("upcoming-bookings.jsp").forward(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Unable to fetch upcoming bookings. Please try again.");
        request.getRequestDispatcher("error.jsp").forward(request, response);
    }
}

}
