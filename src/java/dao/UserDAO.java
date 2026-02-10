package dao;

import java.sql.*;
import model.user;
import model.DatabaseConnection;

public class UserDAO {
    public boolean registerUser(user user) throws SQLException {
        String sql = "INSERT INTO USERS (fullname, email, password) VALUES (?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, user.getFullName());
            stmt.setString(2, user.getEmail());
            stmt.setString(3, user.getPassword());
            return stmt.executeUpdate() > 0;
        }
    }

    public user loginUser(String email, String password) throws SQLException {
        String sql = "SELECT * FROM USERS WHERE email = ? AND password = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, email);
            stmt.setString(2, password);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                user user = new user();
                user.setUserId(rs.getInt("userid"));
                user.setFullName(rs.getString("fullname"));
                user.setEmail(rs.getString("email"));
                return user;
            }
        }
        return null;
    }
}
