package com.automobile.autoflux.servlet;

import com.automobile.autoflux.dao.ServiceRequestDAO;
import com.automobile.autoflux.dao.ServiceTypeDAO;
import com.automobile.autoflux.dao.VehicleDAO;
import com.automobile.autoflux.model.ServiceRequest;
import com.automobile.autoflux.model.ServiceType;
import com.automobile.autoflux.model.User;
import com.automobile.autoflux.model.Vehicle;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/services")
public class ServiceRequestServlet extends HttpServlet {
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
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("pages/login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");
        
        if ("new".equals(action)) {
            // Show new service form
            List<Vehicle> vehicles = vehicleDAO.getVehiclesByUserId(user.getId());
            List<ServiceType> serviceTypes = serviceTypeDAO.getAllServiceTypes();
            
            request.setAttribute("vehicles", vehicles);
            request.setAttribute("serviceTypes", serviceTypes);
            request.getRequestDispatcher("/pages/service-booking.jsp").forward(request, response);
            
        } else if ("history".equals(action)) {
            // Show service history
            List<ServiceRequest> serviceRequests = serviceRequestDAO.getServiceRequestsByUserId(user.getId());
            request.setAttribute("serviceRequests", serviceRequests);
            request.getRequestDispatcher("/pages/service-history.jsp").forward(request, response);
            
        } else if ("details".equals(action)) {
            // Show service details
            int serviceId = Integer.parseInt(request.getParameter("id"));
            ServiceRequest serviceRequest = serviceRequestDAO.getServiceRequestById(serviceId);
            
            if (serviceRequest != null && serviceRequest.getUserId() == user.getId()) {
                request.setAttribute("serviceRequest", serviceRequest);
                request.getRequestDispatcher("/pages/service-details.jsp").forward(request, response);
            } else {
                response.sendRedirect("services?error=Service not found");
            }
            
        } else {
            // Default: show service dashboard
            List<ServiceRequest> activeServices = serviceRequestDAO.getServiceRequestsByUserId(user.getId());
            request.setAttribute("activeServices", activeServices);
            request.getRequestDispatcher("/pages/service-dashboard.jsp").forward(request, response);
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
        
        if ("create".equals(action)) {
            createServiceRequest(request, response, user);
        } else if ("cancel".equals(action)) {
            cancelServiceRequest(request, response, user);
        }
    }
    
    private void createServiceRequest(HttpServletRequest request, HttpServletResponse response, User user) 
            throws IOException {
        try {
            ServiceRequest serviceRequest = new ServiceRequest();
            serviceRequest.setUserId(user.getId());
            serviceRequest.setVehicleId(Integer.parseInt(request.getParameter("vehicleId")));
            serviceRequest.setServiceType(request.getParameter("serviceType"));
            serviceRequest.setProblemDescription(request.getParameter("problemDescription"));
            serviceRequest.setPriority(request.getParameter("priority"));
            serviceRequest.setEstimatedCost(Double.parseDouble(request.getParameter("estimatedCost")));
            
            boolean success = serviceRequestDAO.createServiceRequest(serviceRequest);
            
            if (success) {
                response.sendRedirect("services?success=Service request created successfully");
            } else {
                response.sendRedirect("services?error=Failed to create service request");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("services?error=Error creating service request: " + e.getMessage());
        }
    }
    
    private void cancelServiceRequest(HttpServletRequest request, HttpServletResponse response, User user) 
            throws IOException {
        try {
            int serviceId = Integer.parseInt(request.getParameter("id"));
            boolean success = serviceRequestDAO.updateServiceStatus(serviceId, "cancelled");
            
            if (success) {
                response.sendRedirect("services?success=Service request cancelled successfully");
            } else {
                response.sendRedirect("services?error=Failed to cancel service request");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("services?error=Error cancelling service request: " + e.getMessage());
        }
    }
}