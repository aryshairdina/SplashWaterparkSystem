package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Booking;
import model.DatabaseConnection;

public class BookingDAO {
    public boolean createBooking(Booking booking) throws SQLException {
    String sql = "INSERT INTO BOOKING (userid, bookingdate, status, totalamount, paymentmethod, amenitiestype, visitdate) VALUES (?, ?, ?, ?, ?, ?, ?)";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, booking.getUserId());
        stmt.setString(2, booking.getBookingDate());
        stmt.setString(3, booking.getStatus());
        stmt.setDouble(4, booking.getTotalAmount());
        stmt.setString(5, booking.getPaymentMethod());
        stmt.setString(6, booking.getAmenitiesType()); // Comma-separated string
        stmt.setString(7, booking.getVisitDate());
        return stmt.executeUpdate() > 0;
    }
}


    public List<Booking> getUpcomingBookings(int userId) throws SQLException {
    String sql = "SELECT * FROM BOOKING WHERE userid = ? AND visitdate >= CURRENT_DATE ORDER BY visitdate";
    List<Booking> bookings = new ArrayList<>();
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, userId);
        ResultSet rs = stmt.executeQuery();
        while (rs.next()) {
            Booking booking = new Booking();
            booking.setBookingId(rs.getInt("bookingid"));
            booking.setUserId(rs.getInt("userid"));
            booking.setBookingDate(rs.getString("bookingdate"));
            booking.setStatus(rs.getString("status"));
            booking.setTotalAmount(rs.getDouble("totalamount"));
            booking.setPaymentMethod(rs.getString("paymentmethod"));
            booking.setAmenitiesType(rs.getString("amenitiestype"));
            booking.setVisitDate(rs.getString("visitdate"));
            bookings.add(booking);
        }
    }
    return bookings;
}
    
public List<Booking> getAllBookings() throws SQLException {
    String sql = "SELECT * FROM BOOKING";
    List<Booking> bookings = new ArrayList<>();
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql);
         ResultSet rs = stmt.executeQuery()) {

        System.out.println("Executing query: " + sql);
        while (rs.next()) {
            Booking booking = new Booking();
            booking.setBookingId(rs.getInt("bookingid"));
            booking.setUserId(rs.getInt("userid"));
            booking.setBookingDate(rs.getString("bookingdate"));
            booking.setStatus(rs.getString("status"));
            booking.setTotalAmount(rs.getDouble("totalamount"));
            booking.setPaymentMethod(rs.getString("paymentmethod"));
            booking.setAmenitiesType(rs.getString("amenitiestype"));
            booking.setVisitDate(rs.getString("visitdate"));
            bookings.add(booking);

            System.out.println("Fetched Booking: " + booking.getBookingId());
        }
    } catch (SQLException e) {
        System.err.println("Error fetching bookings: " + e.getMessage());
        throw e;
    }
    System.out.println("Total bookings retrieved: " + bookings.size());
    return bookings;
}

public boolean activateBooking(int bookingId) throws SQLException {
    String sql = "UPDATE BOOKING SET status = 'activated' WHERE bookingid = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, bookingId);
        return stmt.executeUpdate() > 0;
    }
}


public boolean updateBooking(Booking booking) {
    String sql = "UPDATE BOOKING SET status = ?, totalamount = ?, paymentmethod = ?, amenitiestype = ?, visitdate = ? WHERE bookingid = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, booking.getStatus());
        stmt.setDouble(2, booking.getTotalAmount());
        stmt.setString(3, booking.getPaymentMethod());
        stmt.setString(4, booking.getAmenitiesType());
        stmt.setString(5, booking.getVisitDate());
        stmt.setInt(6, booking.getBookingId());

        int rowsUpdated = stmt.executeUpdate();
        System.out.println("Rows updated: " + rowsUpdated); // Log the result
        return rowsUpdated > 0;
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
}


public Booking getBookingById(int bookingId) throws SQLException {
    String sql = "SELECT * FROM BOOKING WHERE bookingid = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, bookingId);

        try (ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                Booking booking = new Booking();
                booking.setBookingId(rs.getInt("bookingid"));
                booking.setUserId(rs.getInt("userid"));
                booking.setBookingDate(rs.getString("bookingdate"));
                booking.setStatus(rs.getString("status"));
                booking.setTotalAmount(rs.getDouble("totalamount"));
                booking.setPaymentMethod(rs.getString("paymentmethod"));
                booking.setAmenitiesType(rs.getString("amenitiestype"));
                booking.setVisitDate(rs.getString("visitdate"));
                return booking;
            }
        }
    }
    return null; // Return null if no booking is found
}

public boolean returnBooking(int bookingId) throws SQLException {
    String sql = "UPDATE BOOKING SET status = 'returned' WHERE bookingid = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, bookingId);
        return stmt.executeUpdate() > 0;
    }
}


}

