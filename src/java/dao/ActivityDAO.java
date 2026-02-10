package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Activity;
import model.DatabaseConnection;

public class ActivityDAO {
    public List<Activity> getAllActivities() throws SQLException {
        String sql = "SELECT * FROM activities";
        List<Activity> activities = new ArrayList<>();
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Activity activity = new Activity();
                activity.setActivityId(rs.getInt("activitiesid"));
                activity.setName(rs.getString("name"));
                activity.setDescription(rs.getString("description"));
                activity.setAdultPrice(rs.getDouble("adultprice"));
                activity.setKidPrice(rs.getDouble("kidprice"));
                activity.setSeniorPrice(rs.getDouble("seniorprice"));
                activities.add(activity);
            }
        }
        return activities;
    }

    
    public boolean addActivity(Activity activity) throws SQLException {
        String sql = "INSERT INTO activities (name, description, adultprice, kidprice, seniorprice) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, activity.getName());
            stmt.setString(2, activity.getDescription());
            stmt.setDouble(3, activity.getAdultPrice());
            stmt.setDouble(4, activity.getKidPrice());
            stmt.setDouble(5, activity.getSeniorPrice());
            return stmt.executeUpdate() > 0;
        }
    }

    public Activity getActivityById(int activityId) throws SQLException {
        String sql = "SELECT * FROM activities WHERE activitiesid = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, activityId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Activity activity = new Activity();
                    activity.setActivityId(rs.getInt("activitiesid"));
                    activity.setName(rs.getString("name"));
                    activity.setDescription(rs.getString("description"));
                    activity.setAdultPrice(rs.getDouble("adultprice"));
                    activity.setKidPrice(rs.getDouble("kidprice"));
                    activity.setSeniorPrice(rs.getDouble("seniorprice"));
                    return activity;
                }
            }
        }
        return null;
    }


    public boolean updateActivity(Activity activity) throws SQLException {
        String sql = "UPDATE activities SET name = ?, description = ?, adultprice = ?, kidprice = ?, seniorprice = ? WHERE activitiesid = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, activity.getName());
            stmt.setString(2, activity.getDescription());
            stmt.setDouble(3, activity.getAdultPrice());
            stmt.setDouble(4, activity.getKidPrice());
            stmt.setDouble(5, activity.getSeniorPrice());
            stmt.setInt(6, activity.getActivityId());
            return stmt.executeUpdate() > 0;
        }
    }

    public boolean deleteActivity(int activityId) throws SQLException {
        String sql = "DELETE FROM activities WHERE activitiesid = ?";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, activityId);
            return stmt.executeUpdate() > 0;
        }
    }
}
