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

@WebServlet("/profile")
public class CustomerProfileServlet extends HttpServlet {
    private UserDAO userDAO;
    
    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }
        
        // Load fresh user data from database
        try {
            User currentUser = userDAO.getUserById(user.getId());
            if (currentUser != null) {
                request.setAttribute("userProfile", currentUser);
            } else {
                request.setAttribute("userProfile", user);
            }
        } catch (Exception e) {
            e.printStackTrace();
            // If error, use session user
            request.setAttribute("userProfile", user);
        }
        
        request.getRequestDispatcher("/pages/profile.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        String redirectURL = request.getContextPath() + "/profile";
        
        try {
            if ("update".equals(action)) {
                // Update profile information
                String username = request.getParameter("username");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String address = request.getParameter("address");
                
                // Update user object
                user.setUsername(username);
                user.setEmail(email);
                user.setPhone(phone);
                user.setAddress(address);
                
                // Save to database
                boolean success = userDAO.updateUser(user);
                
                if (success) {
                    // Update session
                    session.setAttribute("user", user);
                    session.setAttribute("username", username);
                    redirectURL += "?success=Profile+updated+successfully";
                } else {
                    redirectURL += "?error=Failed+to+update+profile";
                }
                
            } else if ("changePassword".equals(action)) {
                // Change password
                String currentPassword = request.getParameter("currentPassword");
                String newPassword = request.getParameter("newPassword");
                String confirmPassword = request.getParameter("confirmPassword");
                
                // Validation
                if (!newPassword.equals(confirmPassword)) {
                    redirectURL += "?error=New+passwords+do+not+match";
                } else if (newPassword.length() < 6) {
                    redirectURL += "?error=Password+must+be+at+least+6+characters";
                } else {
                    // Verify current password (you need to implement this in UserDAO)
                    boolean passwordValid = verifyCurrentPassword(user.getId(), currentPassword);
                    
                    if (passwordValid) {
                        boolean success = userDAO.changePassword(user.getId(), newPassword);
                        if (success) {
                            redirectURL += "?success=Password+changed+successfully";
                        } else {
                            redirectURL += "?error=Failed+to+change+password";
                        }
                    } else {
                        redirectURL += "?error=Current+password+is+incorrect";
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            redirectURL += "?error=An+error+occurred:+" + e.getMessage();
        }
        
        response.sendRedirect(redirectURL);
    }
    
    private boolean verifyCurrentPassword(int userId, String password) {
        try {
            // Get user from database
            User dbUser = userDAO.getUserById(userId);
            if (dbUser != null) {
                // Compare passwords (you should use password hashing in production)
                return dbUser.getPassword().equals(password);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
}