<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
        return;
    }
    
    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/customer-dashboard.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .profile-container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .profile-header {
            background: var(--surface);
            border-radius: 12px;
            padding: 2rem;
            box-shadow: var(--shadow);
            margin-bottom: 2rem;
            display: flex;
            align-items: center;
            gap: 2rem;
        }
        
        .profile-avatar {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 2.5rem;
            font-weight: 600;
        }
        
        .profile-info h1 {
            margin: 0 0 0.5rem 0;
            color: var(--text-primary);
        }
        
        .profile-info p {
            margin: 0;
            color: var(--text-secondary);
        }
        
        .member-since {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-top: 0.5rem;
            font-size: 0.875rem;
            color: var(--text-muted);
        }
        
        .tabs {
            display: flex;
            border-bottom: 1px solid var(--border);
            margin-bottom: 2rem;
        }
        
        .tab {
            padding: 1rem 2rem;
            background: none;
            border: none;
            border-bottom: 3px solid transparent;
            font-size: 1rem;
            font-weight: 500;
            color: var(--text-secondary);
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .tab:hover {
            color: var(--primary-color);
        }
        
        .tab.active {
            color: var(--primary-color);
            border-bottom-color: var(--primary-color);
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        .form-section {
            background: var(--surface);
            border-radius: 12px;
            padding: 2rem;
            box-shadow: var(--shadow);
            margin-bottom: 2rem;
        }
        
        .form-section h3 {
            color: var(--text-primary);
            margin-bottom: 1.5rem;
            font-size: 1.25rem;
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--text-primary);
        }
        
        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 1rem;
            background: var(--background);
            color: var(--text-primary);
            transition: all 0.3s ease;
        }
        
        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.1);
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }
        
        .form-actions {
            display: flex;
            gap: 1rem;
            justify-content: flex-end;
            margin-top: 2rem;
        }
        
        .alert {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
        }
        
        .alert-success {
            background: #d1fae5;
            color: #065f46;
            border: 1px solid #a7f3d0;
        }
        
        .alert-error {
            background: #fee2e2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }
        
        .account-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-top: 2rem;
        }
        
        .stat-card-small {
            background: var(--surface);
            border-radius: 8px;
            padding: 1rem;
            box-shadow: var(--shadow);
        }
        
        .stat-card-small h4 {
            color: var(--text-secondary);
            font-size: 0.875rem;
            margin-bottom: 0.5rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .stat-card-small p {
            color: var(--text-primary);
            font-size: 1.25rem;
            font-weight: 600;
            margin: 0;
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }
    </style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/customer-dashboard" class="nav-brand">
            <span class="logo-icon">⚡</span>
            <span class="logo-text">AutoFlux</span>
        </a>
        <div class="nav-actions">
            <div class="user-menu">
                <div class="user-avatar">
                    <%= user.getUsername().substring(0, 1).toUpperCase() %>
                </div>
                <span class="user-name"><%= user.getUsername() %></span>
            </div>
        </div>
    </nav>

    <div class="dashboard-container">
        <!-- Sidebar -->
        <aside class="sidebar">
            <nav class="sidebar-nav">
                <a href="${pageContext.request.contextPath}/customer-dashboard" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-arrow-left"></i>
                    </div>
                    <span class="nav-text">Back to Dashboard</span>
                </a>
                <a href="${pageContext.request.contextPath}/vehicles" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-car"></i>
                    </div>
                    <span class="nav-text">My Vehicles</span>
                </a>
                <a href="${pageContext.request.contextPath}/services" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-tools"></i>
                    </div>
                    <span class="nav-text">Services</span>
                </a>
            </nav>
        </aside>

        <main class="main-content">
            <div class="page-header">
                <h1>My Profile</h1>
                <button class="btn btn-secondary" onclick="history.back()">
                    <i class="fas fa-arrow-left"></i> Back
                </button>
            </div>
            
            <% if (success != null) { %>
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i> <%= success %>
                </div>
            <% } %>
            
            <% if (error != null) { %>
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i> <%= error %>
                </div>
            <% } %>
            
            <div class="profile-container">
                <!-- Profile Header -->
                <div class="profile-header">
                    <div class="profile-avatar">
                        <%= user.getUsername().substring(0, 1).toUpperCase() %>
                    </div>
                    <div class="profile-info">
                        <h1><%= user.getUsername() %></h1>
                        <p><%= user.getEmail() %></p>
                        <div class="member-since">
                            <i class="fas fa-calendar"></i>
                           <span>Member since <%= user.getCreatedAt() != null ? 
    new java.text.SimpleDateFormat("MMMM yyyy").format(
        new java.util.Date(user.getCreatedAt().getTime())) : 
    "Recently" %></span>
                        </div>
                    </div>
                </div>
                
                <!-- Tabs -->
                <div class="tabs">
                    <button class="tab active" onclick="switchTab('profile')">
                        <i class="fas fa-user"></i> Profile Details
                    </button>
                    <button class="tab" onclick="switchTab('security')">
                        <i class="fas fa-shield-alt"></i> Security
                    </button>
                    <button class="tab" onclick="switchTab('preferences')">
                        <i class="fas fa-cog"></i> Preferences
                    </button>
                </div>
                
                <!-- Profile Details Tab -->
                <div id="profileTab" class="tab-content active">
                    <form action="${pageContext.request.contextPath}/profile" method="post" class="profile-form">
    <input type="hidden" name="action" value="update">
                        
                        <div class="form-section">
                            <h3>Personal Information</h3>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="username">Username *</label>
                                    <input type="text" id="username" name="username" 
                                           value="<%= user.getUsername() != null ? user.getUsername() : "" %>" required>
                                </div>
                                
                                <div class="form-group">
                                    <label for="email">Email Address *</label>
                                    <input type="email" id="email" name="email" 
                                           value="<%= user.getEmail() != null ? user.getEmail() : "" %>" required>
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="phone">Phone Number</label>
                                    <input type="tel" id="phone" name="phone" 
                                           value="<%= user.getPhone() != null ? user.getPhone() : "" %>"
                                           placeholder="+1 (123) 456-7890">
                                </div>
                                
                                <div class="form-group">
                                    <label for="address">Address</label>
                                    <input type="text" id="address" name="address" 
                                           value="<%= user.getAddress() != null ? user.getAddress() : "" %>"
                                           placeholder="123 Main St, City, State">
                                </div>
                            </div>
                        </div>
                        
                        <!-- Account Statistics -->
                        <div class="account-stats">
                            <div class="stat-card-small">
                                <h4>Account Type</h4>
                                <p style="text-transform: capitalize;"><%= user.getRole() != null ? user.getRole() : "Customer" %></p>
                            </div>
                            
                            <div class="stat-card-small">
                                <h4>Member Status</h4>
                                <p>Active</p>
                            </div>
                            
                            <div class="stat-card-small">
                                <h4>Last Updated</h4>
                                <p><%= user.getUpdatedAt() != null ? 
                                    new java.text.SimpleDateFormat("MMM dd, yyyy").format(user.getUpdatedAt()) : "Never" %></p>
                            </div>
                        </div>
                        
                        <div class="form-actions">
                            <button type="button" class="btn btn-secondary" onclick="history.back()">
                                Cancel
                            </button>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> Save Changes
                            </button>
                        </div>
                    </form>
                </div>
                
                <!-- Security Tab -->
                <div id="securityTab" class="tab-content">
                    <div class="form-section">
                        <h3>Change Password</h3>
                        
                        <form action="${pageContext.request.contextPath}/profile" method="post" class="password-form">
                            <input type="hidden" name="action" value="changePassword">
                            
                            <div class="form-group">
                                <label for="currentPassword">Current Password *</label>
                                <input type="password" id="currentPassword" name="currentPassword" required>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="newPassword">New Password *</label>
                                    <input type="password" id="newPassword" name="newPassword" required
                                           pattern=".{6,}" title="Password must be at least 6 characters">
                                    <small style="color: var(--text-muted); font-size: 0.875rem; margin-top: 0.25rem; display: block;">
                                        Minimum 6 characters
                                    </small>
                                </div>
                                
                                <div class="form-group">
                                    <label for="confirmPassword">Confirm New Password *</label>
                                    <input type="password" id="confirmPassword" name="confirmPassword" required>
                                </div>
                            </div>
                            
                            <div class="form-actions">
                                <button type="button" class="btn btn-secondary" onclick="resetPasswordForm()">
                                    Reset
                                </button>
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-key"></i> Change Password
                                </button>
                            </div>
                        </form>
                    </div>
                    
                    <div class="form-section">
                        <h3>Security Information</h3>
                        
                        <div class="account-stats">
                            <div class="stat-card-small">
                                <h4>Last Login</h4>
                                <p>Today</p>
                            </div>
                            
                            <div class="stat-card-small">
                                <h4>Password Age</h4>
                                <p>90 days</p>
                            </div>
                            
                            <div class="stat-card-small">
                                <h4>Two-Factor</h4>
                                <p>Disabled</p>
                            </div>
                        </div>
                        
                        <div class="form-actions">
                            <button type="button" class="btn btn-secondary" onclick="enableTwoFactor()">
                                <i class="fas fa-shield-alt"></i> Enable 2FA
                            </button>
                            <button type="button" class="btn btn-warning" onclick="logoutAllDevices()">
                                <i class="fas fa-sign-out-alt"></i> Logout All Devices
                            </button>
                        </div>
                    </div>
                </div>
                
                <!-- Preferences Tab -->
                <div id="preferencesTab" class="tab-content">
                    <div class="form-section">
                        <h3>Notification Preferences</h3>
                        
                        <div class="form-group">
                            <label>
                                <input type="checkbox" checked>
                                Email notifications for new services
                            </label>
                        </div>
                        
                        <div class="form-group">
                            <label>
                                <input type="checkbox" checked>
                                SMS notifications for service updates
                            </label>
                        </div>
                        
                        <div class="form-group">
                            <label>
                                <input type="checkbox" checked>
                                Promotional offers and updates
                            </label>
                        </div>
                    </div>
                    
                    <div class="form-section">
                        <h3>Display Preferences</h3>
                        
                        <div class="form-group">
                            <label for="themePreference">Theme</label>
                            <select id="themePreference" onchange="changeTheme(this.value)">
                                <option value="light">Light Theme</option>
                                <option value="dark">Dark Theme</option>
                                <option value="auto">Auto (System)</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label>
                                <input type="checkbox" checked>
                                Show animations
                            </label>
                        </div>
                        
                        <div class="form-group">
                            <label>
                                <input type="checkbox">
                                Compact view
                            </label>
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary" onclick="resetPreferences()">
                            Reset to Defaults
                        </button>
                        <button type="button" class="btn btn-primary" onclick="savePreferences()">
                            <i class="fas fa-save"></i> Save Preferences
                        </button>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <script>
        function switchTab(tabName) {
            // Hide all tabs
            document.querySelectorAll('.tab-content').forEach(tab => {
                tab.classList.remove('active');
            });
            
            // Remove active class from all tab buttons
            document.querySelectorAll('.tab').forEach(btn => {
                btn.classList.remove('active');
            });
            
            // Show selected tab
            document.getElementById(tabName + 'Tab').classList.add('active');
            
            // Add active class to clicked button
            event.target.classList.add('active');
        }
        
        function resetPasswordForm() {
            document.querySelector('.password-form').reset();
        }
        
        function changeTheme(theme) {
            if (theme === 'auto') {
                const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
                theme = prefersDark ? 'dark' : 'light';
            }
            
            document.documentElement.setAttribute('data-theme', theme);
            localStorage.setItem('autoflux-theme', theme);
            
            // Show success message
            alert('Theme changed to ' + theme + ' mode');
        }
        
        function enableTwoFactor() {
            alert('Two-factor authentication setup will be available soon.');
        }
        
        function logoutAllDevices() {
            if (confirm('This will log you out from all devices. Continue?')) {
                alert('All devices logged out successfully.');
            }
        }
        
        function resetPreferences() {
            if (confirm('Reset all preferences to default values?')) {
                document.querySelectorAll('#preferencesTab input[type="checkbox"]').forEach(checkbox => {
                    checkbox.checked = false;
                });
                document.getElementById('themePreference').value = 'auto';
                alert('Preferences reset to defaults.');
            }
        }
        
        function savePreferences() {
            // In a real app, this would save to the server
            alert('Preferences saved successfully.');
        }
        
        // Form validation
        document.querySelector('.profile-form')?.addEventListener('submit', function(e) {
            const email = document.getElementById('email').value;
            const phone = document.getElementById('phone').value;
            
            if (email && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
                e.preventDefault();
                alert('Please enter a valid email address');
                return false;
            }
            
            if (phone && !/^[\+]?[1-9][\d]{0,15}$/.test(phone.replace(/[\s\-\(\)]/g, ''))) {
                e.preventDefault();
                alert('Please enter a valid phone number');
                return false;
            }
            
            return true;
        });
        
        document.querySelector('.password-form')?.addEventListener('submit', function(e) {
            const newPassword = document.getElementById('newPassword').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            
            if (newPassword !== confirmPassword) {
                e.preventDefault();
                alert('New passwords do not match');
                return false;
            }
            
            if (newPassword.length < 6) {
                e.preventDefault();
                alert('Password must be at least 6 characters long');
                return false;
            }
            
            return true;
        });
        
        // Initialize theme preference
        const savedTheme = localStorage.getItem('autoflux-theme') || 'light';
        document.getElementById('themePreference').value = savedTheme === 'dark' ? 'dark' : 'light';
    </script>
</body>
</html>