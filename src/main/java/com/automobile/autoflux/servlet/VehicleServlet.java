package com.automobile.autoflux.servlet;

import com.automobile.autoflux.dao.VehicleDAO;
import com.automobile.autoflux.model.Vehicle;
import com.automobile.autoflux.model.User;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/vehicles")
public class VehicleServlet extends HttpServlet {
    private VehicleDAO vehicleDAO;
    
    @Override
    public void init() throws ServletException {
        vehicleDAO = new VehicleDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("pages/login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            request.getRequestDispatcher("/pages/add-vehicle.jsp").forward(request, response);
        } else if ("edit".equals(action)) {
            int vehicleId = Integer.parseInt(request.getParameter("id"));
            Vehicle vehicle = getVehicleById(vehicleId, user.getId());
            if (vehicle != null) {
                request.setAttribute("vehicle", vehicle);
                request.getRequestDispatcher("/pages/edit-vehicle.jsp").forward(request, response);
            } else {
                response.sendRedirect("vehicles?error=Vehicle not found");
            }
        } else {
            // List all vehicles
            List<Vehicle> vehicles = vehicleDAO.getVehiclesByUserId(user.getId());
            request.setAttribute("vehicles", vehicles);
            request.getRequestDispatcher("/pages/vehicle-management.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("pages/login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            addVehicle(request, response, user);
        } else if ("update".equals(action)) {
            updateVehicle(request, response, user);
        } else if ("delete".equals(action)) {
            deleteVehicle(request, response, user);
        }
    }
    
    private void addVehicle(HttpServletRequest request, HttpServletResponse response, User user) 
            throws IOException {
        try {
            Vehicle vehicle = new Vehicle();
            vehicle.setUserId(user.getId());
            vehicle.setVehicleType(request.getParameter("vehicleType"));
            vehicle.setBrand(request.getParameter("brand"));
            vehicle.setModel(request.getParameter("model"));
            vehicle.setYear(Integer.parseInt(request.getParameter("year")));
            vehicle.setColor(request.getParameter("color"));
            vehicle.setFuelType(request.getParameter("fuelType"));
            vehicle.setVehicleNumber(request.getParameter("vehicleNumber"));
            vehicle.setCreatedAt(new Timestamp(System.currentTimeMillis()));
            
            boolean success = vehicleDAO.addVehicle(vehicle);
            
            if (success) {
                response.sendRedirect("vehicles?success=Vehicle added successfully");
            } else {
                response.sendRedirect("vehicles?error=Failed to add vehicle");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("vehicles?error=Error adding vehicle: " + e.getMessage());
        }
    }
    
    private void updateVehicle(HttpServletRequest request, HttpServletResponse response, User user) 
            throws IOException {
        try {
            int vehicleId = Integer.parseInt(request.getParameter("id"));
            Vehicle vehicle = getVehicleById(vehicleId, user.getId());
            
            if (vehicle != null) {
                vehicle.setVehicleType(request.getParameter("vehicleType"));
                vehicle.setBrand(request.getParameter("brand"));
                vehicle.setModel(request.getParameter("model"));
                vehicle.setYear(Integer.parseInt(request.getParameter("year")));
                vehicle.setColor(request.getParameter("color"));
                vehicle.setFuelType(request.getParameter("fuelType"));
                vehicle.setVehicleNumber(request.getParameter("vehicleNumber"));
                
                // Update vehicle in database
                boolean success = vehicleDAO.updateVehicle(vehicle);
                
                if (success) {
                    response.sendRedirect("vehicles?success=Vehicle updated successfully");
                } else {
                    response.sendRedirect("vehicles?error=Failed to update vehicle");
                }
            } else {
                response.sendRedirect("vehicles?error=Vehicle not found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("vehicles?error=Error updating vehicle: " + e.getMessage());
        }
    }
    
    private void deleteVehicle(HttpServletRequest request, HttpServletResponse response, User user) 
            throws IOException {
        try {
            int vehicleId = Integer.parseInt(request.getParameter("id"));
            boolean success = vehicleDAO.deleteVehicle(vehicleId, user.getId());
            
            if (success) {
                response.sendRedirect("vehicles?success=Vehicle deleted successfully");
            } else {
                response.sendRedirect("vehicles?error=Failed to delete vehicle");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("vehicles?error=Error deleting vehicle: " + e.getMessage());
        }
    }
    
    private Vehicle getVehicleById(int vehicleId, int userId) {
        List<Vehicle> vehicles = vehicleDAO.getVehiclesByUserId(userId);
        return vehicles.stream()
                      .filter(v -> v.getId() == vehicleId)
                      .findFirst()
                      .orElse(null);
    }
}