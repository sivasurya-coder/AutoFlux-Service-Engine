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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/pages/register.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String role = request.getParameter("role"); // This will always be "user" now
        
        // Validation
        if (username == null || username.trim().isEmpty()) {
            request.setAttribute("error", "Username is required!");
            request.getRequestDispatcher("/pages/register.jsp").forward(request, response);
            return;
        }
        
        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("error", "Email is required!");
            request.getRequestDispatcher("/pages/register.jsp").forward(request, response);
            return;
        }
        
        if (password == null || password.trim().isEmpty()) {
            request.setAttribute("error", "Password is required!");
            request.getRequestDispatcher("/pages/register.jsp").forward(request, response);
            return;
        }
        
        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match!");
            request.getRequestDispatcher("/pages/register.jsp").forward(request, response);
            return;
        }
        
        // Check if username already exists
        if (userDAO.isUsernameExists(username)) {
            request.setAttribute("error", "Username already exists! Please choose a different one.");
            request.getRequestDispatcher("/pages/register.jsp").forward(request, response);
            return;
        }
        
        // Check if email already exists
        if (userDAO.isEmailExists(email)) {
            request.setAttribute("error", "Email already registered! Please use a different email.");
            request.getRequestDispatcher("/pages/register.jsp").forward(request, response);
            return;
        }
        
        // Create new user - role is automatically "user" from hidden field
        User newUser = new User();
        newUser.setUsername(username.trim());
        newUser.setEmail(email.trim());
        newUser.setPassword(password);
        newUser.setRole("user"); // Force "user" role for public registration
        newUser.setPhone(""); // Empty phone
        newUser.setAddress(""); // Empty address
        
        // Save user to database using UserDAO
        boolean isRegistered = userDAO.registerUser(newUser);
        
        if (isRegistered) {
            HttpSession session = request.getSession();
            session.setAttribute("successMessage", "Account created successfully! Welcome to AutoFlux, " + username + "!");
            session.setAttribute("username", username);
            session.setAttribute("role", "user");
            response.sendRedirect("dashboard");
        } else {
            request.setAttribute("error", "Registration failed! Please try again.");
            request.getRequestDispatcher("/pages/register.jsp").forward(request, response);
        }
    }
}