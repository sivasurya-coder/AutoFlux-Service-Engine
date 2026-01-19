package com.automobile.autoflux.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/portal")
public class PortalRedirectServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        
        // Check if user is logged in
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String role = (String) session.getAttribute("role");
        
        // Redirect based on role
        switch (role) {
            case "admin":
                response.sendRedirect("admin-console.jsp");
                break;
            case "mechanic":
                response.sendRedirect("technician-workspace.jsp");
                break;
            case "staff":
                response.sendRedirect("staff-operations.jsp");
                break;
            default:
            	response.sendRedirect(request.getContextPath() + "/pages/user-portal.jsp?welcome=true");
        }
    }
}