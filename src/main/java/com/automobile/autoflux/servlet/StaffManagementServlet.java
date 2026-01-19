package com.automobile.autoflux.servlet;

import com.automobile.autoflux.dao.UserDAO;
import com.automobile.autoflux.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/staff-management")
public class StaffManagementServlet extends HttpServlet {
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
            List<User> staffMembers = userDAO.getUsersByRole("staff");
            List<User> mechanics = userDAO.getUsersByRole("mechanic");
            List<User> allTeamMembers = userDAO.getAllTeamMembers();
            
            request.setAttribute("staffMembers", staffMembers);
            request.setAttribute("mechanics", mechanics);
            request.setAttribute("allTeamMembers", allTeamMembers);
            request.setAttribute("totalStaff", staffMembers.size());
            request.setAttribute("totalMechanics", mechanics.size());
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error loading team data: " + e.getMessage());
        }
        
        request.getRequestDispatcher("/pages/staff-management.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null || !"admin".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        
        String action = request.getParameter("action");
        
        try {
            if ("addStaff".equals(action)) {
                addNewStaff(request, response);
            } else if ("updateStaff".equals(action)) {
                updateStaffMember(request, response);
            } else if ("deleteStaff".equals(action)) {
                deleteStaffMember(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error processing request: " + e.getMessage());
            doGet(request, response);
        }
    }
    
    private void addNewStaff(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        String phone = request.getParameter("phone");
        
        try {
            User newUser = new User(username, email, password, role);
            newUser.setPhone(phone);
            
            boolean success = userDAO.registerUser(newUser);
            
            if (success) {
                request.getSession().setAttribute("successMessage", 
                    role.substring(0, 1).toUpperCase() + role.substring(1) + " added successfully!");
            } else {
                request.setAttribute("error", "Failed to add staff member. Username or email may already exist.");
            }
        } catch (Exception e) {
            throw new ServletException("Error adding staff member", e);
        }
        
        response.sendRedirect(request.getContextPath() + "/staff-management");
    }
    
    private void updateStaffMember(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String userId = request.getParameter("userId");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String role = request.getParameter("role");
        String phone = request.getParameter("phone");
        
        try {
            User user = userDAO.getUserById(Integer.parseInt(userId));
            if (user != null) {
                user.setUsername(username);
                user.setEmail(email);
                user.setRole(role);
                user.setPhone(phone);
                
                boolean success = userDAO.updateUserProfile(user);
                
                if (success) {
                    request.getSession().setAttribute("successMessage", "Staff member updated successfully!");
                } else {
                    request.setAttribute("error", "Failed to update staff member");
                }
            }
        } catch (Exception e) {
            throw new ServletException("Error updating staff member", e);
        }
        
        response.sendRedirect(request.getContextPath() + "/staff-management");
    }
    
    private void deleteStaffMember(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String userId = request.getParameter("userId");
        
        try {
            boolean success = userDAO.deleteUser(Integer.parseInt(userId));
            
            if (success) {
                request.getSession().setAttribute("successMessage", "Staff member deleted successfully!");
            } else {
                request.setAttribute("error", "Failed to delete staff member");
            }
        } catch (Exception e) {
            throw new ServletException("Error deleting staff member", e);
        }
        
        response.sendRedirect(request.getContextPath() + "/staff-management");
    }
}