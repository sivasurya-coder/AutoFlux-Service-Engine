package com.automobile.autoflux.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        String username = "User";
        
        if (session != null) {
            username = (String) session.getAttribute("username");
            if (username == null) username = "User";
            
            // Invalidate the session
            session.invalidate();
            
            // Create new session for success message
            HttpSession newSession = request.getSession();
            newSession.setAttribute("successMessage", 
                "You have been successfully logged out. See you soon, " + username + "! 👋");
        }
        
        response.sendRedirect("pages/login.jsp");
    }
}