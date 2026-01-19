package com.automobile.autoflux.dao;

import com.automobile.autoflux.model.User;
import com.automobile.autoflux.dao.DatabaseConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;


public class UserDAO {
	
	    
	    // Add this connection method
	    private Connection getConnection() throws SQLException {
	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");
	            return DriverManager.getConnection(
	                "jdbc:mysql://localhost:3306/autoflux_db", "root", "");
	        } catch (ClassNotFoundException e) {
	            throw new SQLException("MySQL JDBC Driver not found", e);
	        }
	    }
	    
	    
	
    
    // User registration
	 // User registration
	    public boolean registerUser(User user) {
	        String sql = "INSERT INTO users (username, email, password, role, phone, address, created_at) VALUES (?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)";
	        
	        try (Connection conn = DatabaseConnection.getConnection();
	             PreparedStatement stmt = conn.prepareStatement(sql)) {
	            
	            stmt.setString(1, user.getUsername());
	            stmt.setString(2, user.getEmail());
	            stmt.setString(3, user.getPassword());
	            stmt.setString(4, user.getRole() != null ? user.getRole() : "customer");
	            stmt.setString(5, user.getPhone());
	            stmt.setString(6, user.getAddress());
	            
	            int rowsAffected = stmt.executeUpdate();
	            System.out.println("Registration - Rows affected: " + rowsAffected);
	            return rowsAffected > 0;
	            
	        } catch (SQLException e) {
	            System.err.println("Error in registerUser: " + e.getMessage());
	            e.printStackTrace();
	            return false;
	        }
	    }
    
    // User login - Fixed method name to match your LoginServlet
    public User authenticateUser(String usernameOrEmail, String password) {
        String sql = "SELECT * FROM users WHERE (username = ? OR email = ?) AND password = ?";
        System.out.println("Login attempt for: " + usernameOrEmail);
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, usernameOrEmail);
            stmt.setString(2, usernameOrEmail);
            stmt.setString(3, password);
            
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
                user.setPhone(rs.getString("phone"));
                user.setAddress(rs.getString("address"));
                user.setCreatedAt(rs.getTimestamp("created_at"));
                System.out.println("Login successful for: " + user.getUsername());
                return user;
            } else {
                System.out.println("No user found with these credentials");
            }
            
        } catch (SQLException e) {
            System.err.println("SQL Error in authenticateUser: " + e.getMessage());
            e.printStackTrace();
        } catch (Exception e) {
            System.err.println("General Error in authenticateUser: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }
    
    // Update user profile
    public boolean updateUserProfile(User user) {
        String sql = "UPDATE users SET username = ?, phone = ?, address = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getPhone());
            stmt.setString(3, user.getAddress());
            stmt.setInt(4, user.getId());
            
            int rowsAffected = stmt.executeUpdate();
            System.out.println("Profile update - Rows affected: " + rowsAffected);
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in updateUserProfile: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Get user by ID
 // Get user by ID with created_at
    public User getUserById(int userId) {
        String sql = "SELECT * FROM users WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
                user.setPhone(rs.getString("phone"));
                user.setAddress(rs.getString("address"));
                
                // ADD THIS LINE
                user.setCreatedAt(rs.getTimestamp("created_at"));
                
                return user;
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getUserById: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }
    
    // Check if email already exists
    public boolean isEmailExists(String email) {
        String sql = "SELECT COUNT(*) FROM users WHERE email = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, email);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            System.err.println("Error in isEmailExists: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
    
    // Check if username already exists
    public boolean isUsernameExists(String username) {
        String sql = "SELECT COUNT(*) FROM users WHERE username = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, username);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            System.err.println("Error in isUsernameExists: " + e.getMessage());
            e.printStackTrace();
        }
        return false;
    }
 /// In your UserDAO.java - FIXED VERSION

public int getTotalUsersCount() throws SQLException {
    String sql = "SELECT COUNT(*) FROM users";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql);
         ResultSet rs = stmt.executeQuery()) {
        return rs.next() ? rs.getInt(1) : 0;
    }
}

public int getUsersCountByRole(String role) throws SQLException {
    String sql = "SELECT COUNT(*) FROM users WHERE role = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, role);
        try (ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }
}

public List<User> getRecentUsers(int limit) throws SQLException {
    List<User> users = new ArrayList<>();
    String sql = "SELECT * FROM users ORDER BY created_at DESC LIMIT ?";
    
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setInt(1, limit);
        try (ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password"));
                user.setRole(rs.getString("role"));
                user.setPhone(rs.getString("phone"));
                user.setAddress(rs.getString("address"));
                
                // ADD THIS LINE
                user.setCreatedAt(rs.getTimestamp("created_at"));
                
                users.add(user);
            }
        }
    }
    return users;
}

public int getUserIdByUsername(String username) throws SQLException {
    String sql = "SELECT id FROM users WHERE username = ?";
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        stmt.setString(1, username);
        try (ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt("id") : -1;
        }
    }
}
public boolean updateUserPassword(int userId, String newPassword) {
    String sql = "UPDATE users SET password = ? WHERE id = ?";
    
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        
        // Hash the password before storing (you'll need a hashing utility)
        String hashedPassword = hashPassword(newPassword);
        stmt.setString(1, hashedPassword);
        stmt.setInt(2, userId);
        
        return stmt.executeUpdate() > 0;
        
    } catch (SQLException e) {
        System.err.println("Error in updateUserPassword: " + e.getMessage());
        e.printStackTrace();
        return false;
    }
}

// Simple password hashing method (you might already have this)
private String hashPassword(String password) {
    try {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] hashedBytes = md.digest(password.getBytes());
        StringBuilder sb = new StringBuilder();
        for (byte b : hashedBytes) {
            sb.append(String.format("%02x", b));
        }
        return sb.toString();
    } catch (NoSuchAlgorithmException e) {
        throw new RuntimeException("Error hashing password", e);
    }
}
public boolean deleteUser(int userId) {
    Connection conn = null;
    try {
        conn = DatabaseConnection.getConnection();
        conn.setAutoCommit(false); // Start transaction
        
        // First, handle related records in service_requests table
        String updateServicesSQL = "UPDATE service_requests SET user_id = NULL WHERE user_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(updateServicesSQL)) {
            stmt.setInt(1, userId);
            stmt.executeUpdate();
        }
        
        // Then delete the user
        String deleteUserSQL = "DELETE FROM users WHERE id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(deleteUserSQL)) {
            stmt.setInt(1, userId);
            int rowsAffected = stmt.executeUpdate();
            
            conn.commit(); // Commit transaction
            return rowsAffected > 0;
        }
        
    } catch (SQLException e) {
        try {
            if (conn != null) conn.rollback(); // Rollback on error
        } catch (SQLException ex) {
            System.err.println("Error rolling back: " + ex.getMessage());
        }
        System.err.println("Error in deleteUser: " + e.getMessage());
        e.printStackTrace();
        return false;
    } finally {
        try {
            if (conn != null) {
                conn.setAutoCommit(true);
                conn.close();
            }
        } catch (SQLException e) {
            System.err.println("Error closing connection: " + e.getMessage());
        }
    }
}
//Get users by role
public List<User> getUsersByRole(String role) {
 List<User> users = new ArrayList<>();
 String sql = "SELECT * FROM users WHERE role = ? ORDER BY username";
 
 try (Connection conn = DatabaseConnection.getConnection();
      PreparedStatement stmt = conn.prepareStatement(sql)) {
     
     stmt.setString(1, role);
     
     try (ResultSet rs = stmt.executeQuery()) {
         while (rs.next()) {
             User user = new User();
             user.setId(rs.getInt("id"));
             user.setUsername(rs.getString("username"));
             user.setEmail(rs.getString("email"));
             user.setPassword(rs.getString("password"));
             user.setRole(rs.getString("role"));
             user.setPhone(rs.getString("phone"));
             user.setAddress(rs.getString("address"));
             users.add(user);
         }
     }
     
 } catch (SQLException e) {
     System.err.println("Error in getUsersByRole: " + e.getMessage());
     e.printStackTrace();
 }
 return users;
}

//Get all team members (staff, mechanic, admin)
public List<User> getAllTeamMembers() {
 List<User> teamMembers = new ArrayList<>();
 String sql = "SELECT * FROM users WHERE role IN ('staff', 'mechanic', 'admin') ORDER BY role, username";
 
 try (Connection conn = DatabaseConnection.getConnection();
      PreparedStatement stmt = conn.prepareStatement(sql);
      ResultSet rs = stmt.executeQuery()) {
     
     while (rs.next()) {
         User user = new User();
         user.setId(rs.getInt("id"));
         user.setUsername(rs.getString("username"));
         user.setEmail(rs.getString("email"));
         user.setPassword(rs.getString("password"));
         user.setRole(rs.getString("role"));
         user.setPhone(rs.getString("phone"));
         user.setAddress(rs.getString("address"));
         teamMembers.add(user);
     }
     
 } catch (SQLException e) {
     System.err.println("Error in getAllTeamMembers: " + e.getMessage());
     e.printStackTrace();
 }
 return teamMembers;
}

//Get all users (for admin)
public List<User> getAllUsers() {
 List<User> users = new ArrayList<>();
 String sql = "SELECT * FROM users ORDER BY role, username";
 
 try (Connection conn = DatabaseConnection.getConnection();
      PreparedStatement stmt = conn.prepareStatement(sql);
      ResultSet rs = stmt.executeQuery()) {
     
     while (rs.next()) {
         User user = new User();
         user.setId(rs.getInt("id"));
         user.setUsername(rs.getString("username"));
         user.setEmail(rs.getString("email"));
         user.setPassword(rs.getString("password"));
         user.setRole(rs.getString("role"));
         user.setPhone(rs.getString("phone"));
         user.setAddress(rs.getString("address"));
         users.add(user);
     }
     
 } catch (SQLException e) {
     System.err.println("Error in getAllUsers: " + e.getMessage());
     e.printStackTrace();
 }
 return users;
}

//Get available mechanics (with less workload)
public List<User> getAvailableMechanics() {
 List<User> mechanics = new ArrayList<>();
 String sql = "SELECT u.*, COUNT(sr.id) as assigned_count " +
              "FROM users u " +
              "LEFT JOIN service_requests sr ON u.id = sr.assigned_staff_id AND sr.status IN ('pending', 'in_progress') " +
              "WHERE u.role = 'mechanic' " +
              "GROUP BY u.id " +
              "ORDER BY assigned_count ASC, u.username";
 
 try (Connection conn = DatabaseConnection.getConnection();
      PreparedStatement stmt = conn.prepareStatement(sql);
      ResultSet rs = stmt.executeQuery()) {
     
     while (rs.next()) {
         User user = new User();
         user.setId(rs.getInt("id"));
         user.setUsername(rs.getString("username"));
         user.setEmail(rs.getString("email"));
         user.setPassword(rs.getString("password"));
         user.setRole(rs.getString("role"));
         user.setPhone(rs.getString("phone"));
         user.setAddress(rs.getString("address"));
         mechanics.add(user);
     }
     
 } catch (SQLException e) {
     System.err.println("Error in getAvailableMechanics: " + e.getMessage());
     e.printStackTrace();
 }
 return mechanics;
}
public boolean updateUser(User user) {
    String sql = "UPDATE users SET username = ?, email = ?, phone = ?, address = ?, updated_at = NOW() WHERE id = ?";
    
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        
        stmt.setString(1, user.getUsername());
        stmt.setString(2, user.getEmail());
        stmt.setString(3, user.getPhone());
        stmt.setString(4, user.getAddress());
        stmt.setInt(5, user.getId());
        
        int rowsUpdated = stmt.executeUpdate();
        return rowsUpdated > 0;
        
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}

public boolean changePassword(int userId, String newPassword) {
    String sql = "UPDATE users SET password = ?, updated_at = NOW() WHERE id = ?";
    
    try (Connection conn = DatabaseConnection.getConnection();
         PreparedStatement stmt = conn.prepareStatement(sql)) {
        
        // Note: In production, you should hash the password
        stmt.setString(1, newPassword);
        stmt.setInt(2, userId);
        
        int rowsUpdated = stmt.executeUpdate();
        return rowsUpdated > 0;
        
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}


}