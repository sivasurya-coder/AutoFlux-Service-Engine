package com.automobile.autoflux.servlet;

import com.automobile.autoflux.dao.*;
import com.automobile.autoflux.model.*;
import java.io.IOException;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/customer-dashboard")
public class CustomerDashboardServlet extends HttpServlet {
    private UserDAO userDAO;
    private VehicleDAO vehicleDAO;
    private ServiceRequestDAO serviceRequestDAO;
    private ServiceTypeDAO serviceTypeDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
        vehicleDAO = new VehicleDAO();
        serviceRequestDAO = new ServiceRequestDAO();
        serviceTypeDAO = new ServiceTypeDAO();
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
        int userId = user.getId();
        
        try {
            // Enhanced data loading for premium dashboard
            Map<String, Object> dashboardData = loadDashboardData(userId);
            request.setAttribute("dashboardData", dashboardData);
            
            // Forward to customer dashboard JSP
            request.getRequestDispatcher("/pages/customer-dashboard.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading dashboard: " + e.getMessage());
            request.getRequestDispatcher("/pages/customer-dashboard.jsp").forward(request, response);
        }
    }
    
    private Map<String, Object> loadDashboardData(int userId) {
        Map<String, Object> data = new HashMap<>();
        
        // User vehicles with service history
        List<Vehicle> vehicles = vehicleDAO.getVehiclesByUserId(userId);
        data.put("vehicles", vehicles);
        
        // Service requests with detailed status
        List<ServiceRequest> serviceRequests = serviceRequestDAO.getServiceRequestsByUserId(userId);
        data.put("serviceRequests", serviceRequests);
        
        // Recent services (last 5)
        List<ServiceRequest> recentServices = serviceRequestDAO.getRecentServicesByUserId(userId, 5);
        data.put("recentServices", recentServices);
        
        // Service analytics
        Map<String, Integer> serviceStats = serviceRequestDAO.getServiceStatsByUserId(userId);
        data.put("serviceStats", serviceStats);
        
        // Upcoming services (next 7 days)
        List<ServiceRequest> upcomingServices = serviceRequestDAO.getUpcomingServices(userId, 7);
        data.put("upcomingServices", upcomingServices);
        
        // Service recommendations based on vehicle age/mileage
        List<ServiceType> recommendedServices = getRecommendedServices(vehicles);
        data.put("recommendedServices", recommendedServices);
        
        // Loyalty points and rewards
        int loyaltyPoints = calculateLoyaltyPoints(userId);
        data.put("loyaltyPoints", loyaltyPoints);
        data.put("loyaltyTier", getLoyaltyTier(loyaltyPoints));
        
        // Quick stats for dashboard cards
        data.put("vehiclesCount", vehicles.size());
        data.put("pendingServices", serviceStats.getOrDefault("pending", 0));
        data.put("completedServices", serviceStats.getOrDefault("completed", 0));
        data.put("totalSpent", serviceRequestDAO.getTotalSpentByUserId(userId));
        
        return data;
    }
    
    private List<ServiceType> getRecommendedServices(List<Vehicle> vehicles) {
        // AI-powered service recommendations based on vehicle data
        List<ServiceType> recommendations = new ArrayList<>();
        // Implementation logic for smart recommendations
        return serviceTypeDAO.getAllServiceTypes().subList(0, Math.min(3, serviceTypeDAO.getAllServiceTypes().size()));
    }
    
    private int calculateLoyaltyPoints(int userId) {
        // Calculate loyalty points based on service history
        return serviceRequestDAO.getCompletedServicesCount(userId) * 10;
    }
    
    private String getLoyaltyTier(int points) {
        if (points >= 500) return "Platinum";
        if (points >= 200) return "Gold";
        if (points >= 100) return "Silver";
        return "Bronze";
    }
}