package dao;

import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Ticket;
import model.DatabaseConnection;

public class TicketDAO {
    public int purchaseTicketAndReturnId(Ticket ticket) throws SQLException {
    String sql = "INSERT INTO TICKET (userid, purchasedate, visitdate, tickettype, totalamount, paymentmethod, adult_quantity, kid_quantity, senior_quantity, email, phone_number, full_name) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
    String[] generatedColumns = { "ticketid" };

    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql, generatedColumns)) {

        stmt.setInt(1, ticket.getUserId());
        stmt.setTimestamp(2, Timestamp.valueOf(ticket.getPurchaseDate()));
        stmt.setString(3, ticket.getVisitDate());
        stmt.setString(4, ticket.getTicketType());
        stmt.setBigDecimal(5, BigDecimal.valueOf(ticket.getTotalAmount()));
        stmt.setString(6, ticket.getPaymentMethod());
        stmt.setInt(7, ticket.getAdultQuantity());
        stmt.setInt(8, ticket.getKidQuantity());
        stmt.setInt(9, ticket.getSeniorQuantity());
        stmt.setString(10, ticket.getEmail());
        stmt.setString(11, ticket.getPhoneNumber());
        stmt.setString(12, ticket.getFullName());

        int rowsAffected = stmt.executeUpdate();
        if (rowsAffected > 0) {
            try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    return generatedKeys.getInt(1); // Return the generated Ticket ID
                }
            }
        }
        return -1;
    } catch (SQLException e) {
        System.err.println("SQL Error: " + e.getMessage());
        throw e;
    }
}





    public List<Ticket> getUpcomingTickets(int userId) throws SQLException {
    String sql = "SELECT * FROM TICKET WHERE userid = ? ";
    List<Ticket> tickets = new ArrayList<>();
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {

        stmt.setInt(1, userId);
        System.out.println("Executing query: " + stmt);

        ResultSet rs = stmt.executeQuery();
        while (rs.next()) {
            Ticket ticket = new Ticket();
            ticket.setTicketId(rs.getInt("ticketid"));
            ticket.setUserId(rs.getInt("userid"));
            ticket.setPurchaseDate(rs.getString("purchasedate"));
            ticket.setVisitDate(rs.getString("visitdate"));
            ticket.setTicketType(rs.getString("tickettype"));
            ticket.setTotalAmount(rs.getDouble("totalamount"));
            ticket.setPaymentMethod(rs.getString("paymentmethod"));
            ticket.setAdultQuantity(rs.getInt("adult_quantity"));
            ticket.setKidQuantity(rs.getInt("kid_quantity"));
            ticket.setSeniorQuantity(rs.getInt("senior_quantity"));
            ticket.setEmail(rs.getString("email"));
            ticket.setPhoneNumber(rs.getString("phone_number"));
            ticket.setFullName(rs.getString("full_name"));
            tickets.add(ticket);
        }
    } catch (SQLException e) {
        System.err.println("Error executing getUpcomingTickets: " + e.getMessage());
        throw e;
    }
    return tickets;
}

    
    public List<Ticket> getAllTickets() throws SQLException {
    String sql = "SELECT * FROM TICKET";
    List<Ticket> tickets = new ArrayList<>();
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql);
         ResultSet rs = stmt.executeQuery()) {
        
        System.out.println("Executing query: " + sql);
        while (rs.next()) {
            Ticket ticket = new Ticket();
            ticket.setTicketId(rs.getInt("ticketid"));
            ticket.setUserId(rs.getInt("userid"));
            ticket.setPurchaseDate(rs.getString("purchasedate"));
            ticket.setVisitDate(rs.getString("visitdate"));
            ticket.setTicketType(rs.getString("tickettype"));
            ticket.setTotalAmount(rs.getDouble("totalamount"));
            ticket.setPaymentMethod(rs.getString("paymentmethod"));
            ticket.setAdultQuantity(rs.getInt("adult_quantity"));
            ticket.setKidQuantity(rs.getInt("kid_quantity"));
            ticket.setSeniorQuantity(rs.getInt("senior_quantity"));
            ticket.setEmail(rs.getString("email"));
            ticket.setPhoneNumber(rs.getString("phone_number"));
            ticket.setFullName(rs.getString("full_name"));
            tickets.add(ticket);
            
            System.out.println("Fetched Ticket ID: " + ticket.getTicketId());
        }
    } catch (SQLException e) {
        System.err.println("Error in getAllTickets: " + e.getMessage());
        throw e;
    }
    System.out.println("Total tickets retrieved: " + tickets.size());
    return tickets;
}
    
    public Ticket getTicketById(int ticketId) throws SQLException {
    String sql = "SELECT * FROM TICKET WHERE ticketid = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, ticketId);
        System.out.println("Executing query: " + stmt); // Debug log
        try (ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                Ticket ticket = new Ticket();
                ticket.setTicketId(rs.getInt("ticketid"));
                ticket.setUserId(rs.getInt("userid"));
                ticket.setPurchaseDate(rs.getString("purchasedate"));
                ticket.setVisitDate(rs.getString("visitdate"));
                ticket.setTicketType(rs.getString("tickettype"));
                ticket.setTotalAmount(rs.getDouble("totalamount"));
                ticket.setPaymentMethod(rs.getString("paymentmethod"));
                ticket.setAdultQuantity(rs.getInt("adult_quantity"));
                ticket.setKidQuantity(rs.getInt("kid_quantity"));
                ticket.setSeniorQuantity(rs.getInt("senior_quantity"));
                ticket.setEmail(rs.getString("email"));
                ticket.setPhoneNumber(rs.getString("phone_number"));
                ticket.setFullName(rs.getString("full_name"));
                System.out.println("Ticket fetched: " + ticket.getTicketId()); // Debug log
                return ticket;
            } else {
                System.out.println("No ticket found for ID: " + ticketId); // Debug log
            }
        }
    } catch (SQLException e) {
        System.err.println("SQL Error in getTicketById: " + e.getMessage());
        throw e;
    }
    return null; // No ticket found
}


    public boolean updateTicket(Ticket ticket) throws SQLException {
    String sql = "UPDATE TICKET SET visitdate = ?, tickettype = ?, totalamount = ?, paymentmethod = ?, full_name = ?, email = ?, phone_number = ? WHERE ticketid = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, ticket.getVisitDate());
        stmt.setString(2, ticket.getTicketType());
        stmt.setDouble(3, ticket.getTotalAmount());
        stmt.setString(4, ticket.getPaymentMethod());
        stmt.setString(5, ticket.getFullName());
        stmt.setString(6, ticket.getEmail());
        stmt.setString(7, ticket.getPhoneNumber());
        stmt.setInt(8, ticket.getTicketId());
        
        int rowsUpdated = stmt.executeUpdate();
        return rowsUpdated > 0; // Return true if update was successful
    }catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}
    
    
    


}
