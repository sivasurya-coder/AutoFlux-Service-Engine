<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - AutoFlux</title>
    
   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link rel="stylesheet" href="/AutoFlux-Service-Engine/css/dashboard.css">



    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
    <!-- Notification System -->
    <div class="notification-container" id="notificationContainer">
        <% if (request.getSession().getAttribute("successMessage") != null) { %>
            <div class="notification success" id="successNotification">
                <div class="notification-icon">✓</div>
                <div class="notification-content">
                    <div class="notification-title">Success</div>
                    <div class="notification-message"><%= request.getSession().getAttribute("successMessage") %></div>
                </div>
                <button class="notification-close">×</button>
            </div>
            <% request.getSession().removeAttribute("successMessage"); %>
        <% } %>
    </div>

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
                    
                    <!-- Profile Dropdown Section -->
                    <div class="profile-section">
                        <button class="profile-trigger">
                            <div class="profile-avatar">
                                ${username.substring(0, 2).toUpperCase()}
                            </div>
                            <span class="profile-name">${username}</span>
                            <i class="fas fa-chevron-down"></i>
                        </button>
                        
                        <div class="profile-dropdown">
                            <div class="dropdown-header">
                                <div class="profile-avatar large">
                                    ${username.substring(0, 2).toUpperCase()}
                                </div>
                                <span class="profile-name">${username}</span>
                                <span class="profile-email">${email != null ? email : 'admin@autoflux.com'}</span>
                                <span class="role-badge role-${role}">${role}</span>
                            </div>
                            
                            <div class="dropdown-menu">
                                <a href="${pageContext.request.contextPath}/admin-profile" class="dropdown-item">
                                    <i class="fas fa-user-cog"></i>
                                    <span>Admin Profile</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/staff-management" class="dropdown-item">
                                    <i class="fas fa-users-cog"></i>
                                    <span>Manage Team</span>
                                </a>
                                <div class="dropdown-divider"></div>
                                <a href="${pageContext.request.contextPath}/logout" class="dropdown-item">
                                    <i class="fas fa-sign-out-alt"></i>
                                    <span>Logout</span>
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </header>

        <!-- Main Content -->
        <main class="dashboard-main">
            <!-- Welcome Section -->
            <div class="welcome-section">
                <div class="welcome-content">
                    <h2>AutoFlux Service Center</h2>
                    <p>Complete Service Management Dashboard</p>
                    <div class="welcome-stats">
                        <div class="stat-badge">
                            <i class="fas fa-clock"></i>
                            <span>Real-time Updates</span>
                        </div>
                        <div class="stat-badge">
                            <i class="fas fa-chart-line"></i>
                            <span>Live Analytics</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Statistics Grid -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon primary">
                        <i class="fas fa-users"></i>
                    </div>
                    <div class="stat-content">
                        <h3 id="totalUsers">${totalUsers}</h3>
                        <p>Total Users</p>
                        <div class="stat-trend">
                            <i class="fas fa-arrow-up"></i>
                            <span>Active</span>
                        </div>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon success">
                        <i class="fas fa-tools"></i>
                    </div>
                    <div class="stat-content">
                        <h3 id="pendingServices">${pendingServices}</h3>
                        <p>Pending Services</p>
                        <div class="stat-trend">
                            <i class="fas fa-clock"></i>
                            <span>Needs Attention</span>
                        </div>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon warning">
                        <i class="fas fa-user-cog"></i>
                    </div>
                    <div class="stat-content">
                        <h3 id="totalMechanics">${totalMechanics}</h3>
                        <p>Active Mechanics</p>
                        <div class="stat-trend">
                            <i class="fas fa-check-circle"></i>
                            <span>Available</span>
                        </div>
                    </div>
                </div>
                
                <div class="stat-card">
                    <div class="stat-icon danger">
                        <i class="fas fa-dollar-sign"></i>
                    </div>
                    <div class="stat-content">
                        <h3 id="totalRevenue">$${totalRevenue}</h3>
                        <p>Total Revenue</p>
                        <div class="stat-trend">
                            <i class="fas fa-chart-line"></i>
                            <span>This Month</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Charts and Quick Actions -->
            <div class="dashboard-content">
                <!-- Left Column -->
                <div class="content-left">
                    <!-- Quick Actions -->
                    <div class="quick-actions-card">
                        <div class="card-header">
                            <h3>Quick Actions</h3>
                            <i class="fas fa-bolt"></i>
                        </div>
                        <div class="actions-grid">
                            <a href="${pageContext.request.contextPath}/manage-queue" class="action-item">
                                <div class="action-icon primary">
                                    <i class="fas fa-list-alt"></i>
                                </div>
                                <div class="action-content">
                                    <h4>Manage Queue</h4>
                                    <p>Service requests & status</p>
                                </div>
                                <i class="fas fa-chevron-right action-arrow"></i>
                            </a>
                            
                            <a href="${pageContext.request.contextPath}/add-services" class="action-item">
                                <div class="action-icon success">
                                    <i class="fas fa-plus-circle"></i>
                                </div>
                                <div class="action-content">
                                    <h4>Add Service</h4>
                                    <p>Create new service request</p>
                                </div>
                                <i class="fas fa-chevron-right action-arrow"></i>
                            </a>
                            
                            <a href="${pageContext.request.contextPath}/staff-management" class="action-item">
                                <div class="action-icon warning">
                                    <i class="fas fa-users-cog"></i>
                                </div>
                                <div class="action-content">
                                    <h4>Manage Team</h4>
                                    <p>Staff & mechanics</p>
                                </div>
                                <i class="fas fa-chevron-right action-arrow"></i>
                            </a>
             
                        </div>
                    </div>

                    <!-- Recent Services -->
                    <div class="recent-card">
                        <div class="card-header">
                            <h3>Recent Service Requests</h3>
                            <a href="${pageContext.request.contextPath}/manage-queue" class="view-all">View All</a>
                        </div>
                        <div class="recent-list">
                            <% 
                                List<ServiceRequest> recentServices = (List<ServiceRequest>) request.getAttribute("recentServices");
                                if (recentServices != null && !recentServices.isEmpty()) {
                                    for (ServiceRequest service : recentServices) {
                            %>
                            <div class="recent-item">
                                <div class="service-info">
                                    <div class="service-type"><%= service.getServiceType() %></div>
                                    <div class="service-customer"><%= service.getVehicleNumber() != null ? service.getVehicleNumber() : "N/A" %></div>
                                </div>
                                <div class="service-status">
                                    <span class="status-badge status-<%= service.getStatus() %>">
                                        <%= service.getStatus() %>
                                    </span>
                                </div>
                            </div>
                            <% 
                                    }
                                } else { 
                            %>
                            <div class="empty-state">
                                <i class="fas fa-inbox"></i>
                                <p>No recent service requests</p>
                            </div>
                            <% } %>
                        </div>
                    </div>
                </div>

                <!-- Right Column -->
                <div class="content-right">
                    <!-- Statistics Chart -->
                    <div class="chart-card">
                        <div class="card-header">
                            <h3>Service Analytics</h3>
                            <div class="chart-legend">
                                <span class="legend-item">
                                    <span class="legend-color pending"></span>
                                    Pending
                                </span>
                                <span class="legend-item">
                                    <span class="legend-color completed"></span>
                                    Completed
                                </span>
                            </div>
                        </div>
                        <div class="chart-container">
                            <canvas id="serviceChart"></canvas>
                        </div>
                    </div>

                    <!-- System Status -->
                    <div class="status-card">
                        <div class="card-header">
                            <h3>System Status</h3>
                            <i class="fas fa-server"></i>
                        </div>
                        <div class="status-list">
                            <div class="status-item online">
                                <div class="status-indicator"></div>
                                <div class="status-content">
                                    <span class="status-title">Database</span>
                                    <span class="status-desc">Connected & Active</span>
                                </div>
                            </div>
                            <div class="status-item online">
                                <div class="status-indicator"></div>
                                <div class="status-content">
                                    <span class="status-title">Services API</span>
                                    <span class="status-desc">Operational</span>
                                </div>
                            </div>
                            <div class="status-item online">
                                <div class="status-indicator"></div>
                                <div class="status-content">
                                    <span class="status-title">User Management</span>
                                    <span class="status-desc">Active</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <script src="${pageContext.request.contextPath}/js/dashboard.js"></script>
</body>
</html>