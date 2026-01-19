package com.automobile.autoflux.dao;

import com.automobile.autoflux.model.ServiceType;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ServiceTypeDAO {
    
    // Get all service types
    public List<ServiceType> getAllServiceTypes() {
        List<ServiceType> serviceTypes = new ArrayList<>();
        String sql = "SELECT * FROM service_types ORDER BY name";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                ServiceType serviceType = new ServiceType();
                serviceType.setId(rs.getInt("id"));
                serviceType.setName(rs.getString("name"));
                serviceType.setDurationMinutes(rs.getInt("duration_minutes"));
                serviceType.setCost(rs.getDouble("cost"));
                serviceTypes.add(serviceType);
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getAllServiceTypes: " + e.getMessage());
            e.printStackTrace();
        }
        return serviceTypes;
    }
    
    // Get service type by ID
    public ServiceType getServiceTypeById(int id) {
        String sql = "SELECT * FROM service_types WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    ServiceType serviceType = new ServiceType();
                    serviceType.setId(rs.getInt("id"));
                    serviceType.setName(rs.getString("name"));
                    serviceType.setDurationMinutes(rs.getInt("duration_minutes"));
                    serviceType.setCost(rs.getDouble("cost"));
                    return serviceType;
                }
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getServiceTypeById: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }
}