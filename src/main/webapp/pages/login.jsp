<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AutoFlux - Service Queue Management</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <!-- Left Panel -->
        <div class="left-panel">
            <div class="logo">
                <span class="logo-icon">⚡</span> AutoFlux
            </div>
            <div class="tagline">Service Queue Management</div>
            
            <ul class="features">
                <li><span class="feature-icon">✓</span> Efficient service management</li>
                <li><span class="feature-icon">✓</span> Real-time queue updates</li>
                <li><span class="feature-icon">✓</span> Customer satisfaction tracking</li>
                <li><span class="feature-icon">✓</span> Automated workflow optimization</li>
            </ul>
        </div>
        
        <!-- Right Panel -->
        <div class="right-panel">
            <h2 class="form-title">Sign In</h2>
            
            <!-- Success Messages -->
            <% if (session.getAttribute("successMessage") != null) { %>
                <div class="alert alert-success">
                    <%= session.getAttribute("successMessage") %>
                    <% session.removeAttribute("successMessage"); %>
                </div>
            <% } %>
            
            <!-- Error Messages -->
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="${pageContext.request.contextPath}/login" method="post">
                <div class="form-group">
                    <label for="username">Username or Email</label>
                    <input type="text" id="username" name="username" required>
                </div>
                
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" required>
                </div>
                
                <button type="submit" class="btn">Sign In</button>
            </form>
            
            <div class="signup-link">
                New to AutoFlux? <a href="${pageContext.request.contextPath}/register">Sign up now</a>
            </div>
        </div>
    </div>
    <script src="${pageContext.request.contextPath}/js/login.js"></script>
</body>
</html>