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

@WebServlet("/admin-profile")
public class ProfileServlet extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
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
            Integer userId = (Integer) session.getAttribute("userId");
            if (userId != null) {
                User user = userDAO.getUserById(userId);
                request.setAttribute("user", user);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading profile: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/pages/admin-profile.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        Integer userId = (Integer) session.getAttribute("userId");
        
        try {
            if ("updateProfile".equals(action)) {
                updateUserProfile(request, response, userId);
            } else if ("changePassword".equals(action)) {
                changeUserPassword(request, response, userId);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error updating profile: " + e.getMessage());
            doGet(request, response);
        }
    }
    
    private void updateUserProfile(HttpServletRequest request, HttpServletResponse response, int userId) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        
        try {
            User user = userDAO.getUserById(userId);
            if (user != null) {
                user.setUsername(username);
                user.setEmail(email);
                user.setPhone(phone);
                user.setAddress(address);
                
                boolean success = userDAO.updateUserProfile(user);
                
                if (success) {
                    // Update session with new username
                    request.getSession().setAttribute("username", username);
                    request.getSession().setAttribute("successMessage", "Profile updated successfully!");
                } else {
                    request.setAttribute("error", "Failed to update profile");
                }
            }
        } catch (Exception e) {
            throw new ServletException("Error updating user profile", e);
        }
        
        response.sendRedirect(request.getContextPath() + "/admin-profile");
    }
    
    private void changeUserPassword(HttpServletRequest request, HttpServletResponse response, int userId) 
            throws ServletException, IOException {
        
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        
        try {
            // Verify current password
            User user = userDAO.getUserById(userId);
            if (user == null || !user.getPassword().equals(currentPassword)) {
                request.setAttribute("error", "Current password is incorrect");
                doGet(request, response);
                return;
            }
            
            if (!newPassword.equals(confirmPassword)) {
                request.setAttribute("error", "New passwords do not match");
                doGet(request, response);
                return;
            }
            
            // Update password
            user.setPassword(newPassword);
            boolean success = userDAO.updateUserPassword(userId, newPassword);
            
            if (success) {
                request.getSession().setAttribute("successMessage", "Password changed successfully!");
            } else {
                request.setAttribute("error", "Failed to change password");
            }
        } catch (Exception e) {
            throw new ServletException("Error changing password", e);
        }
        
        response.sendRedirect(request.getContextPath() + "/admin-profile");
    }
}