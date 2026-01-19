package com.automobile.autoflux.dao;

import com.automobile.autoflux.model.ServiceRequest;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.HashMap; 
import java.util.Map;

public class ServiceRequestDAO {
    
    // Create service request
    public boolean createServiceRequest(ServiceRequest serviceRequest) {
        String sql = "INSERT INTO service_requests (user_id, vehicle_id, service_type, problem_description, priority, token_number, status, estimated_cost) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            String tokenNumber = "TK" + System.currentTimeMillis();
            
            stmt.setInt(1, serviceRequest.getUserId());
            stmt.setInt(2, serviceRequest.getVehicleId());
            stmt.setString(3, serviceRequest.getServiceType());
            stmt.setString(4, serviceRequest.getProblemDescription());
            stmt.setString(5, serviceRequest.getPriority());
            stmt.setString(6, tokenNumber);
            stmt.setString(7, "pending"); // Default status
            stmt.setDouble(8, serviceRequest.getEstimatedCost());
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in createServiceRequest: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Get all service requests for admin dashboard
    public List<ServiceRequest> getAllServiceRequests() {
        List<ServiceRequest> requests = new ArrayList<>();
        String sql = "SELECT sr.*, u.username, v.make, v.model, v.reg_no " +
                    "FROM service_requests sr " +
                    "LEFT JOIN users u ON sr.user_id = u.id " +
                    "LEFT JOIN vehicles v ON sr.vehicle_id = v.vehicle_id " +
                    "ORDER BY sr.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                ServiceRequest request = mapResultSetToServiceRequest(rs);
                requests.add(request);
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getAllServiceRequests: " + e.getMessage());
            e.printStackTrace();
        }
        return requests;
    }
    
    // Get pending services count for dashboard
    public int getPendingServicesCount() {
        String sql = "SELECT COUNT(*) FROM service_requests WHERE status IN ('pending', 'in_progress')";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        } catch (SQLException e) {
            System.err.println("Error in getPendingServicesCount: " + e.getMessage());
            return 0;
        }
    }
    
    // Get completed services count
    public int getCompletedServicesCount() {
        String sql = "SELECT COUNT(*) FROM service_requests WHERE status = 'completed'";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        } catch (SQLException e) {
            System.err.println("Error in getCompletedServicesCount: " + e.getMessage());
            return 0;
        }
    }
    
    // Get total revenue
    public double getTotalRevenue() {
        String sql = "SELECT COALESCE(SUM(actual_cost), 0) FROM service_requests WHERE status = 'completed'";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getDouble(1) : 0.0;
        } catch (SQLException e) {
            System.err.println("Error in getTotalRevenue: " + e.getMessage());
            return 0.0;
        }
    }
    
    // Get total services count
    public int getTotalServicesCount() {
        String sql = "SELECT COUNT(*) FROM service_requests";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        } catch (SQLException e) {
            System.err.println("Error in getTotalServicesCount: " + e.getMessage());
            return 0;
        }
    }
    
    // Get assigned services count for mechanic
    public int getAssignedServicesCount(int mechanicId) {
        String sql = "SELECT COUNT(*) FROM service_requests WHERE assigned_staff_id = ? AND status IN ('pending', 'in_progress')";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, mechanicId);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        } catch (SQLException e) {
            System.err.println("Error in getAssignedServicesCount: " + e.getMessage());
            return 0;
        }
    }

    // Get completed services count for mechanic
    public int getMyCompletedServicesCount(int mechanicId) {
        String sql = "SELECT COUNT(*) FROM service_requests WHERE assigned_staff_id = ? AND status = 'completed'";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, mechanicId);
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        } catch (SQLException e) {
            System.err.println("Error in getMyCompletedServicesCount: " + e.getMessage());
            return 0;
        }
    }

    // Get services by mechanic
    public List<ServiceRequest> getServicesByMechanic(int mechanicId) {
        List<ServiceRequest> requests = new ArrayList<>();
        String sql = "SELECT sr.*, u.username, v.make, v.model, v.reg_no " +
                    "FROM service_requests sr " +
                    "LEFT JOIN users u ON sr.user_id = u.id " +
                    "LEFT JOIN vehicles v ON sr.vehicle_id = v.vehicle_id " +
                    "WHERE sr.assigned_staff_id = ? ORDER BY sr.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, mechanicId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    ServiceRequest request = mapResultSetToServiceRequest(rs);
                    requests.add(request);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error in getServicesByMechanic: " + e.getMessage());
            e.printStackTrace();
        }
        return requests;
    }
    
    
    
    // Get recent services
    public List<ServiceRequest> getRecentServices(int limit) {
        List<ServiceRequest> requests = new ArrayList<>();
        String sql = "SELECT sr.*, u.username, v.make, v.model, v.reg_no " +
                    "FROM service_requests sr " +
                    "LEFT JOIN users u ON sr.user_id = u.id " +
                    "LEFT JOIN vehicles v ON sr.vehicle_id = v.vehicle_id " +
                    "ORDER BY sr.created_at DESC LIMIT ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, limit);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    ServiceRequest request = mapResultSetToServiceRequest(rs);
                    requests.add(request);
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getRecentServices: " + e.getMessage());
            e.printStackTrace();
        }
        return requests;
    }
    
    // UPDATE SERVICE STATUS METHODS - ADDED MULTIPLE VERSIONS
    
    // Version 1: Update status only (2 parameters)
    public boolean updateServiceStatus(int serviceId, String status) {
        String sql = "UPDATE service_requests SET status = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setInt(2, serviceId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in updateServiceStatus: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Version 2: Update status with mechanic ID (3 parameters)
    public boolean updateServiceStatus(int serviceId, String status, int mechanicId) {
        String sql = "UPDATE service_requests SET status = ?, assigned_staff_id = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setInt(2, mechanicId);
            stmt.setInt(3, serviceId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in updateServiceStatus: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Version 3: Update status with optional mechanic ID
    public boolean updateServiceStatus(int serviceId, String status, Integer mechanicId) {
        String sql = "UPDATE service_requests SET status = ?, assigned_staff_id = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            
            if (mechanicId != null && mechanicId > 0) {
                stmt.setInt(2, mechanicId);
            } else {
                stmt.setNull(2, Types.INTEGER);
            }
            
            stmt.setInt(3, serviceId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in updateServiceStatus: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Version 4: Update status with actual cost
    public boolean updateServiceStatus(int serviceId, String status, double actualCost) {
        String sql = "UPDATE service_requests SET status = ?, actual_cost = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setDouble(2, actualCost);
            stmt.setInt(3, serviceId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in updateServiceStatus: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Assign mechanic to service
    public boolean assignMechanic(int serviceId, int mechanicId) {
        String sql = "UPDATE service_requests SET assigned_staff_id = ?, status = 'in_progress', updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, mechanicId);
            stmt.setInt(2, serviceId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in assignMechanic: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Complete service with actual cost
    public boolean completeService(int serviceId, double actualCost) {
        String sql = "UPDATE service_requests SET status = 'completed', actual_cost = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setDouble(1, actualCost);
            stmt.setInt(2, serviceId);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in completeService: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // PLACEHOLDER METHODS FOR DASHBOARD
    
    public double getAverageServiceTime() {
        // Temporary placeholder - implement proper calculation
        String sql = "SELECT AVG(TIMESTAMPDIFF(HOUR, created_at, updated_at)) FROM service_requests WHERE status = 'completed'";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getDouble(1) : 2.5;
        } catch (SQLException e) {
            System.err.println("Error in getAverageServiceTime: " + e.getMessage());
            return 2.5; // fallback value
        }
    }

    public Map<String, Integer> getServiceTypeDistribution() {
        Map<String, Integer> distribution = new HashMap<>();
        String sql = "SELECT service_type, COUNT(*) as count FROM service_requests GROUP BY service_type";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                distribution.put(rs.getString("service_type"), rs.getInt("count"));
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getServiceTypeDistribution: " + e.getMessage());
            // Fallback to placeholder data
            distribution.put("Oil Change", 15);
            distribution.put("Brake Service", 8);
            distribution.put("Tire Rotation", 12);
        }
        return distribution;
    }

    public Map<String, Integer> getMechanicPerformance() {
        Map<String, Integer> performance = new HashMap<>();
        String sql = "SELECT u.username, COUNT(*) as completed_count " +
                    "FROM service_requests sr " +
                    "JOIN users u ON sr.assigned_staff_id = u.id " +
                    "WHERE sr.status = 'completed' " +
                    "GROUP BY sr.assigned_staff_id, u.username";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                performance.put(rs.getString("username"), rs.getInt("completed_count"));
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getMechanicPerformance: " + e.getMessage());
            // Fallback to placeholder data
            performance.put("John Mechanic", 25);
            performance.put("Sarah Technician", 18);
            performance.put("Mike Engineer", 22);
        }
        return performance;
    }

    public int getRepeatCustomersCount() {
        String sql = "SELECT COUNT(*) FROM (SELECT user_id FROM service_requests GROUP BY user_id HAVING COUNT(*) > 1) as repeat_customers";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        } catch (SQLException e) {
            System.err.println("Error in getRepeatCustomersCount: " + e.getMessage());
            return 45; // fallback value
        }
    }
 public List<ServiceRequest> getServiceRequestsByUserId(int userId) {
	    List<ServiceRequest> requests = new ArrayList<>();
	    String sql = "SELECT sr.*, v.make, v.model, v.reg_no " +
	                "FROM service_requests sr " +
	                "LEFT JOIN vehicles v ON sr.vehicle_id = v.vehicle_id " +
	                "WHERE sr.user_id = ? ORDER BY sr.created_at DESC";
	    
	    try (Connection conn = DatabaseConnection.getConnection();
	         PreparedStatement stmt = conn.prepareStatement(sql)) {
	        stmt.setInt(1, userId);
	        try (ResultSet rs = stmt.executeQuery()) {
	            while (rs.next()) {
	                ServiceRequest request = mapResultSetToServiceRequest(rs);
	                requests.add(request);
	            }
	        }
	    } catch (SQLException e) {
	        System.err.println("Error in getServiceRequestsByUserId: " + e.getMessage());
	        e.printStackTrace();
	        // Return empty list on error
	    }
	    return requests;
	}
    public List<ServiceRequest> getServicesByStatus(String status) {
        List<ServiceRequest> requests = new ArrayList<>();
        String sql = "SELECT sr.*, u.username, v.make, v.model, v.reg_no " +
                    "FROM service_requests sr " +
                    "LEFT JOIN users u ON sr.user_id = u.id " +
                    "LEFT JOIN vehicles v ON sr.vehicle_id = v.vehicle_id " +
                    "WHERE sr.status = ? ORDER BY sr.created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    ServiceRequest request = mapResultSetToServiceRequest(rs);
                    requests.add(request);
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getServicesByStatus: " + e.getMessage());
            e.printStackTrace();
        }
        return requests;
    }
 // Get pending services count for a specific user
    public int getPendingServicesCount(int userId) {
        String sql = "SELECT COUNT(*) FROM service_requests WHERE user_id = ? AND status IN ('pending', 'in_progress')";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getPendingServicesCount for user: " + e.getMessage());
            e.printStackTrace();
            return 0;
        }
        
    }
 // Get recent services by user ID with limit
    public List<ServiceRequest> getRecentServicesByUserId(int userId, int limit) {
        List<ServiceRequest> requests = new ArrayList<>();
        String sql = "SELECT sr.*, v.make, v.model, v.reg_no " +
                    "FROM service_requests sr " +
                    "LEFT JOIN vehicles v ON sr.vehicle_id = v.vehicle_id " +
                    "WHERE sr.user_id = ? ORDER BY sr.created_at DESC LIMIT ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            stmt.setInt(2, limit);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    ServiceRequest request = new ServiceRequest();
                    request.setId(rs.getInt("id"));
                    request.setUserId(rs.getInt("user_id"));
                    request.setVehicleId(rs.getInt("vehicle_id"));
                    request.setServiceType(rs.getString("service_type"));
                    request.setProblemDescription(rs.getString("problem_description"));
                    request.setTokenNumber(rs.getString("token_number"));
                    request.setStatus(rs.getString("status"));
                    request.setPriority(rs.getString("priority"));
                    request.setEstimatedCost(rs.getDouble("estimated_cost"));
                    request.setActualCost(rs.getDouble("actual_cost"));
                    request.setCreatedAt(rs.getTimestamp("created_at"));
                    
                    // Vehicle details
                    request.setBrand(rs.getString("make"));
                    request.setModel(rs.getString("model"));
                    request.setVehicleNumber(rs.getString("reg_no"));
                    
                    requests.add(request);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error in getRecentServicesByUserId: " + e.getMessage());
            e.printStackTrace();
        }
        return requests;
    }
 // Get service statistics by user ID
    public Map<String, Integer> getServiceStatsByUserId(int userId) {
        Map<String, Integer> stats = new HashMap<>();
        
        String sql = "SELECT status, COUNT(*) as count " +
                    "FROM service_requests " +
                    "WHERE user_id = ? " +
                    "GROUP BY status";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    String status = rs.getString("status");
                    int count = rs.getInt("count");
                    stats.put(status, count);
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getServiceStatsByUserId: " + e.getMessage());
            e.printStackTrace();
            // Return empty map or default values on error
        }
        
        return stats;
    }
 // Get upcoming services for a user within the next X days
    public List<ServiceRequest> getUpcomingServices(int userId, int days) {
        List<ServiceRequest> upcomingServices = new ArrayList<>();
        
        String sql = "SELECT sr.*, v.make, v.model, v.reg_no " +
                    "FROM service_requests sr " +
                    "LEFT JOIN vehicles v ON sr.vehicle_id = v.vehicle_id " +
                    "WHERE sr.user_id = ? " +
                    "AND sr.status IN ('pending', 'in_progress') " +
                    "AND sr.created_at >= DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY) " +
                    "ORDER BY sr.created_at ASC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    ServiceRequest request = new ServiceRequest();
                    request.setId(rs.getInt("id"));
                    request.setUserId(rs.getInt("user_id"));
                    request.setVehicleId(rs.getInt("vehicle_id"));
                    request.setServiceType(rs.getString("service_type"));
                    request.setProblemDescription(rs.getString("problem_description"));
                    request.setTokenNumber(rs.getString("token_number"));
                    request.setStatus(rs.getString("status"));
                    request.setPriority(rs.getString("priority"));
                    request.setEstimatedCost(rs.getDouble("estimated_cost"));
                    request.setActualCost(rs.getDouble("actual_cost"));
                    request.setCreatedAt(rs.getTimestamp("created_at"));
                    
                    // Vehicle details
                    request.setBrand(rs.getString("make"));
                    request.setModel(rs.getString("model"));
                    request.setVehicleNumber(rs.getString("reg_no"));
                    
                    upcomingServices.add(request);
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getUpcomingServices: " + e.getMessage());
            e.printStackTrace();
        }
        
        return upcomingServices;
    }
 // Get total amount spent by user ID (sum of actual_cost for completed services)
    public double getTotalSpentByUserId(int userId) {
        String sql = "SELECT COALESCE(SUM(actual_cost), 0) as total_spent " +
                    "FROM service_requests " +
                    "WHERE user_id = ? AND status = 'completed'";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getDouble("total_spent");
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getTotalSpentByUserId: " + e.getMessage());
            e.printStackTrace();
        }
        
        return 0.0;
    }
 // CHANGE FROM PRIVATE TO PUBLIC
    public ServiceRequest mapResultSetToServiceRequest(ResultSet rs) throws SQLException {
        ServiceRequest request = new ServiceRequest();
        request.setId(rs.getInt("id"));
        request.setUserId(rs.getInt("user_id"));
        request.setVehicleId(rs.getInt("vehicle_id"));
        request.setServiceType(rs.getString("service_type"));
        request.setProblemDescription(rs.getString("problem_description"));
        request.setTokenNumber(rs.getString("token_number"));
        request.setStatus(rs.getString("status"));
        request.setPriority(rs.getString("priority"));
        request.setAssignedStaffId(rs.getInt("assigned_staff_id"));
        request.setEstimatedCost(rs.getDouble("estimated_cost"));
        request.setActualCost(rs.getDouble("actual_cost"));
        request.setCreatedAt(rs.getTimestamp("created_at"));
        request.setUpdatedAt(rs.getTimestamp("updated_at"));
        
        // Handle scheduled_date safely - it might not exist in database
        try {
            request.setScheduledDate(rs.getTimestamp("scheduled_date"));
        } catch (SQLException e) {
            // Column doesn't exist, set to null
            request.setScheduledDate(null);
        }
        
        // Additional display fields
        request.setVehicleNumber(rs.getString("reg_no"));
        request.setBrand(rs.getString("make"));
        request.setModel(rs.getString("model"));
        
        return request;
    }
 // Get completed services count for specific user
    public int getCompletedServicesCount(int userId) {
        String sql = "SELECT COUNT(*) FROM service_requests WHERE user_id = ? AND status = 'completed'";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getCompletedServicesCount for user: " + e.getMessage());
            e.printStackTrace();
            return 0;
        }
    }
 // Get service request by ID
    public ServiceRequest getServiceRequestById(int serviceId) {
        String sql = "SELECT sr.*, u.username, v.make, v.model, v.reg_no " +
                    "FROM service_requests sr " +
                    "LEFT JOIN users u ON sr.user_id = u.id " +
                    "LEFT JOIN vehicles v ON sr.vehicle_id = v.vehicle_id " +
                    "WHERE sr.id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, serviceId);
            
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToServiceRequest(rs);
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getServiceRequestById: " + e.getMessage());
            e.printStackTrace();
        }
        
        return null; // Return null if not found
    }   
}