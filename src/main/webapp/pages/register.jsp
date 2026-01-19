<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AutoFlux - Create Account</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css">
</head>
<body>
    <!-- Toast Messages Container -->
    <div class="toast-container" id="toastContainer"></div>

    <div class="register-container">
        <!-- Left Panel -->
        <div class="left-panel">
            <div class="logo">
                <span class="logo-icon">⚡</span> AutoFlux
            </div>
            <div class="tagline">Service Queue Management</div>
            
            <ul class="benefits">
                <li>
                    <span class="benefit-icon">🚀</span>
                    <span>Quick service requests in under 2 minutes</span>
                </li>
                <li>
                    <span class="benefit-icon">📱</span>
                    <span>Real-time service status updates</span>
                </li>
                <li>
                    <span class="benefit-icon">🔧</span>
                    <span>Expert mechanics and quality service</span>
                </li>
                <li>
                    <span class="benefit-icon">💰</span>
                    <span>Competitive pricing with no hidden costs</span>
                </li>
                <li>
                    <span class="benefit-icon">⭐</span>
                    <span>Priority service for registered members</span>
                </li>
            </ul>
        </div>
        
        <!-- Right Panel -->
        <div class="right-panel">
            <div class="form-header">
                <h2 class="form-title">Create Your Account</h2>
                <p class="form-subtitle">Join thousands of satisfied customers</p>
            </div>
            
            <!-- Display Servlet Errors -->
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error" style="margin-bottom: 20px;">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="${pageContext.request.contextPath}/register" method="post" id="registerForm">
                <div class="form-group">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" required 
                           placeholder="Choose a unique username"
                           value="<%= request.getParameter("username") != null ? request.getParameter("username") : "" %>">
                </div>
                
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" required 
                           placeholder="your@email.com"
                           value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required 
                           placeholder="Create a strong password">
                    <div class="password-strength">
                        <div class="strength-bar" id="passwordStrength"></div>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="confirmPassword">Confirm Password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required 
                           placeholder="Re-enter your password">
                </div>
                
                <!-- Hidden role field - Always set to "user" for public registration -->
                <input type="hidden" name="role" value="user">
                
                <button type="submit" class="btn-register" id="registerBtn">
                    Create Account
                </button>
            </form>
            
            <div class="login-link">
                Already have an account? 
                <a href="${pageContext.request.contextPath}/pages/login.jsp">Sign in here</a>
            </div>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/register.js"></script>
</body>
</html>