package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.StaffLog;
import model.DatabaseConnection;

public class StaffLogDAO {
    public List<StaffLog> getStaffLogs(int staffId) throws SQLException {
        String sql = "SELECT * FROM STAFF_BOOKING WHERE staffid = ? UNION SELECT * FROM STAFF_TICKET WHERE staffid = ?";
        List<StaffLog> logs = new ArrayList<>();
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, staffId);
            stmt.setInt(2, staffId);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                StaffLog log = new StaffLog();
                log.setStaffId(rs.getInt("staffid"));
                log.setActionId(rs.getInt("bookingid") != 0 ? rs.getInt("bookingid") : rs.getInt("ticketid"));
                log.setActionType(rs.getString("action"));
                log.setTimestamp(rs.getString("timestamp"));
                logs.add(log);
            }
        }
        return logs;
    }
    
    public boolean insertStaffLog(int staffId, int bookingId, String action) {
    String sql = "INSERT INTO STAFF_BOOKING (staffid, bookingid, action, timestamp) VALUES (?, ?, ?, CURRENT_TIMESTAMP)";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, staffId);
        stmt.setInt(2, bookingId);
        stmt.setString(3, action);
        int rowsInserted = stmt.executeUpdate();
        return rowsInserted > 0;
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
}
    
    public boolean insertStaffLogForTicket(int staffId, int ticketId, String action) {
    String sql = "INSERT INTO STAFF_TICKET (staffid, ticketid, action, timestamp) VALUES (?, ?, ?, CURRENT_TIMESTAMP)";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, staffId);
        stmt.setInt(2, ticketId);
        stmt.setString(3, action);
        int rowsInserted = stmt.executeUpdate();
        return rowsInserted > 0;
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
}
    
    public List<String[]> getStaffBookingLogs() {
    List<String[]> logs = new ArrayList<>();
    String sql = "SELECT sb.staffid, s.username, sb.bookingid, sb.action, sb.timestamp " +
                 "FROM staff_booking sb " +
                 "JOIN staff s ON sb.staffid = s.staffid " +
                 "ORDER BY sb.timestamp DESC";

    try (Connection con = DatabaseConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            logs.add(new String[]{
                    rs.getString("staffid"),
                    rs.getString("username"),
                    rs.getString("bookingid"),
                    rs.getString("action"),
                    rs.getString("timestamp")
            });
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return logs;
}


    public List<String[]> getStaffTicketLogs() {
    List<String[]> logs = new ArrayList<>();
    String sql = "SELECT st.staffid, s.username, st.ticketid, st.action, st.timestamp " +
                 "FROM staff_ticket st " +
                 "JOIN staff s ON st.staffid = s.staffid " +
                 "ORDER BY st.timestamp DESC";

    try (Connection con = DatabaseConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            logs.add(new String[]{
                    rs.getString("staffid"),
                    rs.getString("username"),
                    rs.getString("ticketid"),
                    rs.getString("action"),
                    rs.getString("timestamp")
            });
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return logs;
}

}

