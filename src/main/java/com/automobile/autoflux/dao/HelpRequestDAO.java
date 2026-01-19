package com.automobile.autoflux.dao;

import com.automobile.autoflux.model.HelpRequest;
import com.automobile.autoflux.dao.DatabaseConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class HelpRequestDAO {
    
    // Create help request
    public boolean createHelpRequest(HelpRequest helpRequest) {
        String sql = "INSERT INTO help_requests (user_id, subject, message) VALUES (?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, helpRequest.getUserId());
            stmt.setString(2, helpRequest.getSubject());
            stmt.setString(3, helpRequest.getMessage());
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in createHelpRequest: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Get help requests by user ID
    public List<HelpRequest> getHelpRequestsByUserId(int userId) {
        List<HelpRequest> requests = new ArrayList<>();
        String sql = "SELECT * FROM help_requests WHERE user_id = ? ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                HelpRequest request = new HelpRequest();
                request.setId(rs.getInt("id"));
                request.setUserId(rs.getInt("user_id"));
                request.setSubject(rs.getString("subject"));
                request.setMessage(rs.getString("message"));
                request.setStatus(rs.getString("status"));
                request.setAdminNotes(rs.getString("admin_notes"));
                
                // Handle timestamp conversion safely
                Timestamp timestamp = rs.getTimestamp("created_at");
                if (timestamp != null) {
                    request.setCreatedAt(timestamp.toLocalDateTime());
                }
                
                requests.add(request);
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getHelpRequestsByUserId: " + e.getMessage());
            e.printStackTrace();
        }
        return requests;
    }
}