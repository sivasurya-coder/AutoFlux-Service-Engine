<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Profile - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="dashboard-container">
        <!-- Header -->
        <header class="dashboard-header">
            <div class="header-content">
                <div class="brand">
                    <div class="brand-logo">AF</div>
                    <div class="brand-text">
                        <h1>AutoFlux Admin</h1>
                    </div>
                </div>
                <div class="user-info">
                    <div class="user-welcome">
                        <span>Welcome, <strong>${username}</strong></span>
                        <span class="role-badge role-${role}">${role}</span>
                    </div>
                    <!-- Profile dropdown same as dashboard -->
                </div>
            </div>
        </header>

        <main class="dashboard-main">
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-content">
                    <h1>Admin Profile</h1>
                    <p>Manage your account settings and preferences</p>
                </div>
                <div class="header-actions">
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i>
                        Back to Dashboard
                    </a>
                </div>
            </div>

            <div class="profile-content">
                <!-- Left Column - Profile Info -->
                <div class="profile-left">
                    <!-- Profile Card -->
                    <div class="profile-card">
                        <div class="profile-header">
                            <div class="profile-avatar large">
                                ${user.username.substring(0, 2).toUpperCase()}
                            </div>
                            <div class="profile-info">
                                <h2>${user.username}</h2>
                                <p class="profile-email">${user.email}</p>
                                <span class="role-badge role-${user.role}">${user.role}</span>
                            </div>
                        </div>
                        
                        <div class="profile-stats">
                            <div class="stat-item">
                                <div class="stat-number">${totalServices != null ? totalServices : '0'}</div>
                                <div class="stat-label">Services Managed</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">${totalRevenue != null ? totalRevenue : '0'}</div>
                                <div class="stat-label">Revenue Generated</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number">${teamMembers != null ? teamMembers : '0'}</div>
                                <div class="stat-label">Team Members</div>
                            </div>
                        </div>
                    </div>

                    <!-- Security Card -->
                    <div class="security-card">
                        <div class="card-header">
                            <h3>Security</h3>
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <div class="security-items">
                            <div class="security-item">
                                <div class="security-icon success">
                                    <i class="fas fa-check-circle"></i>
                                </div>
                                <div class="security-content">
                                    <h4>Password Strength</h4>
                                    <p>Your password is strong</p>
                                </div>
                            </div>
                            <div class="security-item">
                                <div class="security-icon warning">
                                    <i class="fas fa-clock"></i>
                                </div>
                                <div class="security-content">
                                    <h4>Last Login</h4>
                                    <p>Today at <%= new java.util.Date().toString().substring(11, 16) %></p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Right Column - Forms -->
                <div class="profile-right">
                    <!-- Profile Update Form -->
                    <div class="form-card">
                        <div class="card-header">
                            <h3>Profile Information</h3>
                            <i class="fas fa-user-edit"></i>
                        </div>
                        
                        <form id="profileForm" method="post" action="${pageContext.request.contextPath}/admin-profile" class="profile-form">
                            <input type="hidden" name="action" value="updateProfile">
                            
                            <div class="form-grid">
                                <div class="form-group">
                                    <label for="username">Username *</label>
                                    <input type="text" id="username" name="username" 
                                           value="${user.username}" required class="form-input">
                                </div>
                                
                                <div class="form-group">
                                    <label for="email">Email Address *</label>
                                    <input type="email" id="email" name="email" 
                                           value="${user.email}" required class="form-input">
                                </div>
                                
                                <div class="form-group">
                                    <label for="phone">Phone Number</label>
                                    <input type="tel" id="phone" name="phone" 
                                           value="${user.phone != null ? user.phone : ''}" 
                                           class="form-input" placeholder="+1 (555) 123-4567">
                                </div>
                                
                                <div class="form-group full-width">
                                    <label for="address">Address</label>
                                    <textarea id="address" name="address" rows="3" 
                                              class="form-textarea" 
                                              placeholder="Enter your full address">${user.address != null ? user.address : ''}</textarea>
                                </div>
                            </div>
                            
                            <div class="form-actions">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-save"></i>
                                    Update Profile
                                </button>
                            </div>
                        </form>
                    </div>

                    <!-- Password Change Form -->
                    <div class="form-card">
                        <div class="card-header">
                            <h3>Change Password</h3>
                            <i class="fas fa-key"></i>
                        </div>
                        
                        <form id="passwordForm" method="post" action="${pageContext.request.contextPath}/admin-profile" class="password-form">
                            <input type="hidden" name="action" value="changePassword">
                            
                            <div class="form-group">
                                <label for="currentPassword">Current Password *</label>
                                <input type="password" id="currentPassword" name="currentPassword" 
                                       required class="form-input" placeholder="Enter current password">
                            </div>
                            
                            <div class="form-group">
                                <label for="newPassword">New Password *</label>
                                <input type="password" id="newPassword" name="newPassword" 
                                       required class="form-input" placeholder="Enter new password">
                                <div class="password-strength">
                                    <div class="strength-bar" id="passwordStrength"></div>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <label for="confirmPassword">Confirm New Password *</label>
                                <input type="password" id="confirmPassword" name="confirmPassword" 
                                       required class="form-input" placeholder="Confirm new password">
                            </div>
                            
                            <div class="form-actions">
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-lock"></i>
                                    Change Password
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <script src="${pageContext.request.contextPath}/js/admin-profile.js"></script>
</body>
</html>