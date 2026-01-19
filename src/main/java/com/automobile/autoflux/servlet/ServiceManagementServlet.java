package com.automobile.autoflux.servlet;

import com.automobile.autoflux.dao.ServiceRequestDAO;
import com.automobile.autoflux.dao.ServiceTypeDAO;
import com.automobile.autoflux.dao.VehicleDAO;
import com.automobile.autoflux.model.ServiceRequest;
import com.automobile.autoflux.model.ServiceType;
import com.automobile.autoflux.model.Vehicle;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/add-services")
public class ServiceManagementServlet extends HttpServlet {
    private ServiceRequestDAO serviceRequestDAO;
    private ServiceTypeDAO serviceTypeDAO;
    private VehicleDAO vehicleDAO;
    
    @Override
    public void init() throws ServletException {
        serviceRequestDAO = new ServiceRequestDAO();
        serviceTypeDAO = new ServiceTypeDAO();
        vehicleDAO = new VehicleDAO();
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
            List<ServiceType> serviceTypes = serviceTypeDAO.getAllServiceTypes();
            List<Vehicle> vehicles = vehicleDAO.getAllVehicles();
            
            request.setAttribute("serviceTypes", serviceTypes);
            request.setAttribute("vehicles", vehicles);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading service data: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/pages/add-services.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String vehicleId = request.getParameter("vehicleId");
        String serviceType = request.getParameter("serviceType");
        String problemDescription = request.getParameter("problemDescription");
        String priority = request.getParameter("priority");
        String customService = request.getParameter("customService");
        String estimatedCost = request.getParameter("estimatedCost");
        
        try {
            ServiceRequest serviceRequest = new ServiceRequest();
            serviceRequest.setUserId((Integer) session.getAttribute("userId"));
            serviceRequest.setVehicleId(Integer.parseInt(vehicleId));
            serviceRequest.setServiceType(customService != null && !customService.isEmpty() ? customService : serviceType);
            serviceRequest.setProblemDescription(problemDescription);
            serviceRequest.setPriority(priority);
            
            if (estimatedCost != null && !estimatedCost.isEmpty()) {
                serviceRequest.setEstimatedCost(Double.parseDouble(estimatedCost));
            }
            
            boolean success = serviceRequestDAO.createServiceRequest(serviceRequest);
            
            if (success) {
                session.setAttribute("successMessage", "Service request created successfully!");
                response.sendRedirect(request.getContextPath() + "/manage-queue");
            } else {
                request.setAttribute("error", "Failed to create service request");
                doGet(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error creating service: " + e.getMessage());
            doGet(request, response);
        }
    }
}