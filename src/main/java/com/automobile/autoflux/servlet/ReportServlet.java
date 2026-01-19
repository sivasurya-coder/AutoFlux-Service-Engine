package com.automobile.autoflux.servlet;

import com.automobile.autoflux.dao.ServiceRequestDAO;
import com.automobile.autoflux.dao.UserDAO;
import com.automobile.autoflux.model.ServiceRequest;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/view-reports")
public class ReportServlet extends HttpServlet {
    private ServiceRequestDAO serviceRequestDAO;
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        serviceRequestDAO = new ServiceRequestDAO();
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        System.out.println("=== ReportServlet Accessed ===");
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            System.out.println("No session - redirecting to login");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        if (!"admin".equals(session.getAttribute("role"))) {
            System.out.println("Not admin - access denied");
            response.sendError(403, "Access denied");
            return;
        }
        
        // Set user attributes
        request.setAttribute("username", session.getAttribute("username"));
        request.setAttribute("role", session.getAttribute("role"));
        request.setAttribute("email", session.getAttribute("email"));
        
        try {
            // Get report data
            Map<String, Object> reportData = generateReportData();
            request.setAttribute("reportData", reportData);
            
            // Get recent services
            List<ServiceRequest> recentServices = serviceRequestDAO.getRecentServices(50);
            request.setAttribute("recentServices", recentServices);
            
            System.out.println("Report data loaded successfully");
            
        } catch (Exception e) {
            System.out.println("Error in ReportServlet: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Error generating reports: " + e.getMessage());
        }
        
        // Forward to JSP
        System.out.println("Forwarding to JSP...");
        request.getRequestDispatcher("/pages/view-reports.jsp").forward(request, response);
    }
    
    private Map<String, Object> generateReportData() {
        Map<String, Object> data = new HashMap<>();
        
        try {
            // Add sample data for testing
            data.put("totalServices", 150);
            data.put("completedServices", 120);
            data.put("pendingServices", 30);
            data.put("totalRevenue", 45500.75);
            data.put("totalCustomers", 85);
            data.put("repeatCustomers", 45);
            
        } catch (Exception e) {
            // Set default values
            data.put("totalServices", 0);
            data.put("completedServices", 0);
            data.put("pendingServices", 0);
            data.put("totalRevenue", 0.0);
            data.put("totalCustomers", 0);
            data.put("repeatCustomers", 0);
        }
        
        return data;
    }
}