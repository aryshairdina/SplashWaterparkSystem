package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Staff;
import model.DatabaseConnection;

public class StaffDAO {
    public boolean loginStaff(String username, String password) throws SQLException {
        String sql = "SELECT * FROM STAFF WHERE username = ? AND password = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, username);
            stmt.setString(2, password);
            ResultSet rs = stmt.executeQuery();
            return rs.next();
        }
    }
    
    public boolean addStaff(Staff staff) throws SQLException {
    String sql = "INSERT INTO STAFF (fullName, email, phoneNumber, username, password, staffrole) VALUES (?, ?, ?, ?, ?, ?)";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, staff.getFullName());
        stmt.setString(2, staff.getEmail());
        stmt.setString(3, staff.getPhoneNumber());
        stmt.setString(4, staff.getUsername());
        stmt.setString(5, staff.getPassword());
        stmt.setString(6, staff.getStaffRole()); // Staff Role added
        return stmt.executeUpdate() > 0;
    }
}


    public List<Staff> getAllStaff() throws SQLException {
    String sql = "SELECT * FROM STAFF";
    List<Staff> staffList = new ArrayList<>();
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql);
         ResultSet rs = stmt.executeQuery()) {
        while (rs.next()) {
            Staff staff = new Staff();
            staff.setStaffId(rs.getInt("staffId"));
            staff.setFullName(rs.getString("fullName"));
            staff.setEmail(rs.getString("email"));
            staff.setPhoneNumber(rs.getString("phoneNumber"));
            staff.setUsername(rs.getString("username"));
            staff.setPassword(rs.getString("password"));
            staff.setStaffRole(rs.getString("staffrole")); // New field
            staffList.add(staff);
        }
    }
    return staffList;
}


    public Staff getStaffById(int staffId) throws SQLException {
    String sql = "SELECT * FROM STAFF WHERE staffId = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, staffId);
        try (ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) {
                Staff staff = new Staff();
                staff.setStaffId(rs.getInt("staffId"));
                staff.setFullName(rs.getString("fullName"));
                staff.setEmail(rs.getString("email"));
                staff.setPhoneNumber(rs.getString("phoneNumber"));
                staff.setUsername(rs.getString("username"));
                staff.setPassword(rs.getString("password"));
                staff.setStaffRole(rs.getString("staffrole")); // New field
                return staff;
            }
        }
    }
    return null;
}


    public boolean updateStaff(Staff staff) throws SQLException {
    String sql = "UPDATE STAFF SET fullName = ?, email = ?, phoneNumber = ?, username = ?, staffrole = ? WHERE staffId = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, staff.getFullName());
        stmt.setString(2, staff.getEmail());
        stmt.setString(3, staff.getPhoneNumber());
        stmt.setString(4, staff.getUsername());
        stmt.setString(5, staff.getStaffRole()); // New field
        stmt.setInt(6, staff.getStaffId());
        return stmt.executeUpdate() > 0;
    }
}
    
    public boolean deleteStaff(int staffId) throws SQLException {
    String sql = "DELETE FROM STAFF WHERE staffId = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, staffId);
        return stmt.executeUpdate() > 0;
    }
}


    
    
}
