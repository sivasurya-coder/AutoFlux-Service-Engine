package com.automobile.autoflux.servlet;

import com.automobile.autoflux.dao.ServiceRequestDAO;
import com.automobile.autoflux.model.ServiceRequest;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/manage-queue")
public class ServiceQueueServlet extends HttpServlet {
    private ServiceRequestDAO serviceRequestDAO;
    
    @Override
    public void init() throws ServletException {
        serviceRequestDAO = new ServiceRequestDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        try {
            List<ServiceRequest> allServices = serviceRequestDAO.getAllServiceRequests();
            List<ServiceRequest> pendingServices = serviceRequestDAO.getServicesByStatus("pending");
            List<ServiceRequest> inProgressServices = serviceRequestDAO.getServicesByStatus("in_progress");
            
            request.setAttribute("allServices", allServices);
            request.setAttribute("pendingServices", pendingServices);
            request.setAttribute("inProgressServices", inProgressServices);
            request.setAttribute("totalQueue", allServices.size());
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading service queue: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/pages/manage-queue.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String serviceId = request.getParameter("serviceId");
        String status = request.getParameter("status");
        String assignedStaff = request.getParameter("assignedStaff");
        
        try {
            if ("updateStatus".equals(action) && serviceId != null) {
                boolean success = serviceRequestDAO.updateServiceStatus(
                    Integer.parseInt(serviceId), status, assignedStaff != null ? Integer.parseInt(assignedStaff) : null
                );
                
                if (success) {
                    request.getSession().setAttribute("successMessage", "Service status updated successfully!");
                } else {
                    request.setAttribute("error", "Failed to update service status");
                }
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error updating service: " + e.getMessage());
        }
        
        response.sendRedirect(request.getContextPath() + "/manage-queue");
    }
}