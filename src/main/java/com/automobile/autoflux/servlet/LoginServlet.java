package com.automobile.autoflux.servlet;

import com.automobile.autoflux.dao.UserDAO;
import com.automobile.autoflux.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("pages/login.jsp");
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String usernameOrEmail = request.getParameter("username");
        String password = request.getParameter("password");
        
        User user = userDAO.authenticateUser(usernameOrEmail, password);
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user); // Store entire user object
            session.setAttribute("username", user.getUsername());
            session.setAttribute("role", user.getRole());
            session.setAttribute("userId", user.getId()); // Store user ID
            
            // Add login success message
            session.setAttribute("successMessage", "Successfully logged in! Welcome back, " + user.getUsername() + "!");
            
            // Redirect based on role
            if ("admin".equals(user.getRole())) {
                response.sendRedirect("dashboard");
            } else {
                response.sendRedirect("customer-dashboard");
            }
        } else {
            request.setAttribute("error", "Invalid username/email or password!");
            request.getRequestDispatcher("/pages/login.jsp").forward(request, response);
        }
    }
}