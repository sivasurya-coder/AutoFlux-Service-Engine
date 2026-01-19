package com.automobile.autoflux.servlet;

import com.automobile.autoflux.dao.*;
import com.automobile.autoflux.model.*;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    private UserDAO userDAO;
    private ServiceRequestDAO serviceRequestDAO;
    private VehicleDAO vehicleDAO;
    private ServiceTypeDAO serviceTypeDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
        serviceRequestDAO = new ServiceRequestDAO();
        vehicleDAO = new VehicleDAO();
        serviceTypeDAO = new ServiceTypeDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        // Check if user is logged in
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }
        
        String role = (String) session.getAttribute("role");
        String username = (String) session.getAttribute("username");
        
        request.setAttribute("username", username);
        request.setAttribute("role", role);
        
        try {
            // Load role-specific data
            if ("admin".equals(role)) {
                loadAdminData(request);
                request.getRequestDispatcher("/pages/dashboard.jsp").forward(request, response);
            } else if ("mechanic".equals(role)) {
                loadMechanicData(request, username);
                request.getRequestDispatcher("/pages/mechanic-dashboard.jsp").forward(request, response);
            } else if ("staff".equals(role)) {
                loadStaffData(request, username);
                request.getRequestDispatcher("/pages/staff-dashboard.jsp").forward(request, response);
            } else {
                // Customer dashboard
                loadCustomerData(request, username);
                request.getRequestDispatcher("/pages/customer-dashboard.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading dashboard: " + e.getMessage());
            request.getRequestDispatcher("/pages/dashboard.jsp").forward(request, response);
        }
    }
    
    private void loadAdminData(HttpServletRequest request) throws Exception {
        // Admin statistics - REAL DATA FROM DATABASE
        int totalUsers = userDAO.getTotalUsersCount();
        int totalMechanics = userDAO.getUsersCountByRole("mechanic");
        int totalStaff = userDAO.getUsersCountByRole("staff");
        int totalCustomers = userDAO.getUsersCountByRole("user");
        int pendingServices = serviceRequestDAO.getPendingServicesCount();
        int completedServices = serviceRequestDAO.getCompletedServicesCount();
        double totalRevenue = serviceRequestDAO.getTotalRevenue();
        int activeVehicles = vehicleDAO.getActiveVehiclesCount();
        
        // Recent data
        List<ServiceRequest> recentServices = serviceRequestDAO.getAllServiceRequests();
        List<User> recentUsers = userDAO.getRecentUsers(5);
        
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalMechanics", totalMechanics);
        request.setAttribute("totalStaff", totalStaff);
        request.setAttribute("totalCustomers", totalCustomers);
        request.setAttribute("pendingServices", pendingServices);
        request.setAttribute("completedServices", completedServices);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("activeVehicles", activeVehicles);
        request.setAttribute("recentServices", recentServices);
        request.setAttribute("recentUsers", recentUsers);
    }
    
    private void loadMechanicData(HttpServletRequest request, String username) throws Exception {
        // Mechanic-specific data
        int userId = userDAO.getUserIdByUsername(username);
        int assignedServices = serviceRequestDAO.getAssignedServicesCount(userId);
        int completedServices = serviceRequestDAO.getMyCompletedServicesCount(userId);
        List<ServiceRequest> myServices = serviceRequestDAO.getServicesByMechanic(userId);
        
        request.setAttribute("assignedServices", assignedServices);
        request.setAttribute("completedServices", completedServices);
        request.setAttribute("myServices", myServices);
    }
    
    private void loadStaffData(HttpServletRequest request, String username) throws Exception {
        // Staff-specific data
        int totalQueue = serviceRequestDAO.getPendingServicesCount();
        List<ServiceRequest> queueServices = serviceRequestDAO.getAllServiceRequests();
        
        request.setAttribute("totalQueue", totalQueue);
        request.setAttribute("queueServices", queueServices);
    }
    
    private void loadCustomerData(HttpServletRequest request, String username) throws Exception {
        // Customer-specific data
        int userId = userDAO.getUserIdByUsername(username);
        List<Vehicle> myVehicles = vehicleDAO.getVehiclesByCustomer(userId);
        List<ServiceRequest> myServices = serviceRequestDAO.getServiceRequestsByUserId(userId);
        List<ServiceType> availableServices = serviceTypeDAO.getAllServiceTypes();
        
        request.setAttribute("myVehicles", myVehicles);
        request.setAttribute("myServices", myServices);
        request.setAttribute("availableServices", availableServices);
    }
}