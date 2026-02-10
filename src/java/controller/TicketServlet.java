package controller;

import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;
import dao.TicketDAO;
import java.sql.Timestamp;
import model.Ticket;
import model.user;

public class TicketServlet extends HttpServlet {
    private TicketDAO ticketDAO = new TicketDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("buyTicket".equals(action)) {
            purchaseTicket(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("upcoming-tickets".equals(action)) {
            viewUpcomingTickets(request, response);
        }
    }

    private void purchaseTicket(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
    HttpSession session = request.getSession();
    user currentUser = (user) session.getAttribute("currentUser");

    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    try {
        Ticket ticket = new Ticket();
        ticket.setUserId(currentUser.getUserId());
        ticket.setPurchaseDate(new Timestamp(System.currentTimeMillis()).toString());
        ticket.setVisitDate(request.getParameter("visitDate"));
        ticket.setTicketType(request.getParameter("ticketType"));
        ticket.setTotalAmount(Double.parseDouble(request.getParameter("totalAmount")));
        ticket.setPaymentMethod(request.getParameter("paymentMethod"));
        ticket.setAdultQuantity(Integer.parseInt(request.getParameter("adultQuantity")));
        ticket.setKidQuantity(Integer.parseInt(request.getParameter("kidQuantity")));
        ticket.setSeniorQuantity(Integer.parseInt(request.getParameter("seniorQuantity")));
        ticket.setEmail(request.getParameter("email"));
        ticket.setPhoneNumber(request.getParameter("phoneNumber"));
        ticket.setFullName(request.getParameter("fullName"));

        // Insert into database and retrieve generated Ticket ID
        int generatedTicketId = ticketDAO.purchaseTicketAndReturnId(ticket);
        if (generatedTicketId > 0) {
            // Forward the request to the confirmation JSP with the Ticket object
            Ticket savedTicket = ticketDAO.getTicketById(generatedTicketId);
            request.setAttribute("ticket", savedTicket);
            request.getRequestDispatcher("ticket-confirmation.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Failed to purchase ticket! No rows were affected.");
            request.getRequestDispatcher("buy_ticket.jsp").forward(request, response);
        }
    } catch (NumberFormatException e) {
        e.printStackTrace();
        request.setAttribute("error", "Invalid number format: " + e.getMessage());
        request.getRequestDispatcher("buy_ticket.jsp").forward(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "An unexpected error occurred: " + e.getMessage());
        request.getRequestDispatcher("buy_ticket.jsp").forward(request, response);
    }
}




    private void viewUpcomingTickets(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    HttpSession session = request.getSession();
    user currentUser = (user) session.getAttribute("currentUser");

    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    try {
        // Fetch upcoming tickets for the current user
        List<Ticket> tickets = ticketDAO.getUpcomingTickets(currentUser.getUserId());

        if (tickets.isEmpty()) {
            request.setAttribute("message", "No upcoming tickets found.");
        } else {
            request.setAttribute("tickets", tickets);
        }

        request.getRequestDispatcher("upcoming-tickets.jsp").forward(request, response);
    } catch (Exception e) {
        e.printStackTrace();
        request.setAttribute("error", "Unable to fetch upcoming tickets. Please try again.");
        request.getRequestDispatcher("error.jsp").forward(request, response); // Redirect to an error page if needed
    }
}

}
