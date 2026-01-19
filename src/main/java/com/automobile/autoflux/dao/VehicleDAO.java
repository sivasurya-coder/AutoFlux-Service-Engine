package com.automobile.autoflux.dao;

import com.automobile.autoflux.model.Vehicle;
import com.automobile.autoflux.dao.DatabaseConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VehicleDAO {
    
    // Add new vehicle
    public boolean addVehicle(Vehicle vehicle) {
        String sql = "INSERT INTO vehicles (user_id, vehicle_type, brand, model, year, license_plate, vin) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, vehicle.getUserId());
            stmt.setString(2, vehicle.getVehicleType());
            stmt.setString(3, vehicle.getBrand());
            stmt.setString(4, vehicle.getModel());
            stmt.setInt(5, vehicle.getYear());
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in addVehicle: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    
    // Get vehicles by user ID
    public List<Vehicle> getVehiclesByUserId(int userId) {
        List<Vehicle> vehicles = new ArrayList<>();
        String sql = "SELECT * FROM vehicles WHERE user_id = ? ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setUserId(rs.getInt("user_id"));
                vehicle.setVehicleType(rs.getString("vehicle_type"));
                vehicle.setBrand(rs.getString("brand"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setYear(rs.getInt("year"));
               
                // Handle timestamp conversion safely
                Timestamp timestamp = rs.getTimestamp("created_at");
                if (timestamp != null) {
                	vehicle.setCreatedAt(timestamp);
                }
                
                vehicles.add(vehicle);
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getVehiclesByUserId: " + e.getMessage());
            e.printStackTrace();
        }
        return vehicles;
    }
    
    // Delete vehicle
    public boolean deleteVehicle(int vehicleId, int userId) {
        String sql = "DELETE FROM vehicles WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, vehicleId);
            stmt.setInt(2, userId);
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in deleteVehicle: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }
    public List<Vehicle> getVehiclesByCustomer(int userId) throws SQLException {
        List<Vehicle> vehicles = new ArrayList<>();
        String sql = "SELECT * FROM vehicles WHERE customer_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Vehicle vehicle = new Vehicle();
                    vehicle.setId(rs.getInt("vehicle_id"));
                    vehicle.setUserId(rs.getInt("customer_id"));
                    vehicle.setBrand(rs.getString("make"));
                    vehicle.setModel(rs.getString("model"));
                    vehicle.setVehicleNumber(rs.getString("reg_no"));
                    vehicle.setCreatedAt(rs.getTimestamp("created_at"));
                    vehicles.add(vehicle);
                }
            }
        }
        return vehicles;
    }
    public int getActiveVehiclesWithServices() throws SQLException {
        String sql = "SELECT COUNT(DISTINCT v.vehicle_id) FROM vehicles v " +
                    "JOIN service_requests sr ON v.vehicle_id = sr.vehicle_id " +
                    "WHERE sr.status IN ('pending', 'in_progress')";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }
    public int getActiveVehiclesCount() throws SQLException {
        String sql = "SELECT COUNT(*) FROM vehicles";
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            return rs.next() ? rs.getInt(1) : 0;
        }
    }
    public List<Vehicle> getAllVehicles() {
        List<Vehicle> vehicles = new ArrayList<>();
        String sql = "SELECT * FROM vehicles ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setUserId(rs.getInt("user_id"));
                vehicle.setVehicleNumber(rs.getString("vehicle_number"));
                vehicle.setVehicleType(rs.getString("vehicle_type"));
                vehicle.setBrand(rs.getString("brand"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setYear(rs.getInt("year"));
                vehicle.setColor(rs.getString("color"));
                vehicle.setFuelType(rs.getString("fuel_type"));
                vehicle.setLastServiceDate(rs.getTimestamp("last_service_date"));
                vehicle.setCreatedAt(rs.getTimestamp("created_at"));
                
                vehicles.add(vehicle);
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getAllVehicles: " + e.getMessage());
            e.printStackTrace();
        }
        return vehicles;
    }
 // Add these methods to your existing VehicleDAO class

    public boolean updateVehicle(Vehicle vehicle) {
        String sql = "UPDATE vehicles SET vehicle_type = ?, brand = ?, model = ?, year = ?, color = ?, fuel_type = ?, vehicle_number = ? WHERE id = ? AND user_id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, vehicle.getVehicleType());
            stmt.setString(2, vehicle.getBrand());
            stmt.setString(3, vehicle.getModel());
            stmt.setInt(4, vehicle.getYear());
            stmt.setString(5, vehicle.getColor());
            stmt.setString(6, vehicle.getFuelType());
            stmt.setString(7, vehicle.getVehicleNumber());
            stmt.setInt(8, vehicle.getId());
            stmt.setInt(9, vehicle.getUserId());
            
            return stmt.executeUpdate() > 0;
            
        } catch (SQLException e) {
            System.err.println("Error in updateVehicle: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    public Vehicle getVehicleById(int vehicleId) {
        String sql = "SELECT * FROM vehicles WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, vehicleId);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Vehicle vehicle = new Vehicle();
                vehicle.setId(rs.getInt("id"));
                vehicle.setUserId(rs.getInt("user_id"));
                vehicle.setVehicleType(rs.getString("vehicle_type"));
                vehicle.setBrand(rs.getString("brand"));
                vehicle.setModel(rs.getString("model"));
                vehicle.setYear(rs.getInt("year"));
                vehicle.setColor(rs.getString("color"));
                vehicle.setFuelType(rs.getString("fuel_type"));
                vehicle.setVehicleNumber(rs.getString("vehicle_number"));
                vehicle.setCreatedAt(rs.getTimestamp("created_at"));
                return vehicle;
            }
            
        } catch (SQLException e) {
            System.err.println("Error in getVehicleById: " + e.getMessage());
            e.printStackTrace();
        }
        return null;
    }
 

  
}