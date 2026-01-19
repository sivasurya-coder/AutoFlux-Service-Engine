<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reports & Analytics - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="icon" type="image/x-icon" href="/AutoFlux-Service-Engine/assets/images/favicon.ico">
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

        <main class="dashboard-main">
            <!-- Page Header -->
            <div class="page-header">
                <div class="header-content">
                    <h1>Reports & Analytics</h1>
                    <p>Comprehensive service center performance insights</p>
                    <div class="header-stats">
                        <div class="stat-badge">
                            <i class="fas fa-chart-line"></i>
                            <span>Real-time Analytics</span>
                        </div>
                        <div class="stat-badge">
                            <i class="fas fa-download"></i>
                            <span>Export Ready</span>
                        </div>
                    </div>
                </div>
                <div class="header-actions">
                    <button class="btn btn-primary" onclick="exportReports()">
                        <i class="fas fa-file-export"></i>
                        Export Report
                    </button>
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i>
                        Back to Dashboard
                    </a>
                </div>
            </div>

            <% 
                Map<String, Object> reportData = (Map<String, Object>) request.getAttribute("reportData");
                if (reportData != null) {
            %>

            <!-- Key Metrics -->
            <div class="metrics-grid">
                <div class="metric-card">
                    <div class="metric-icon revenue">
                        <i class="fas fa-dollar-sign"></i>
                    </div>
                    <div class="metric-content">
                        <h3>$${reportData.totalRevenue != null ? reportData.totalRevenue : '0.00'}</h3>
                        <p>Total Revenue</p>
                        <div class="metric-trend up">
                            <i class="fas fa-arrow-up"></i>
                            <span>This month</span>
                        </div>
                    </div>
                </div>
                
                <div class="metric-card">
                    <div class="metric-icon services">
                        <i class="fas fa-tools"></i>
                    </div>
                    <div class="metric-content">
                        <h3>${reportData.totalServices != null ? reportData.totalServices : '0'}</h3>
                        <p>Total Services</p>
                        <div class="metric-trend up">
                            <i class="fas fa-arrow-up"></i>
                            <span>All time</span>
                        </div>
                    </div>
                </div>
                
                <div class="metric-card">
                    <div class="metric-icon completed">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div class="metric-content">
                        <h3>${reportData.completedServices != null ? reportData.completedServices : '0'}</h3>
                        <p>Completed Services</p>
                        <div class="metric-trend up">
                            <i class="fas fa-arrow-up"></i>
                            <span>Completed</span>
                        </div>
                    </div>
                </div>
                
                <div class="metric-card">
                    <div class="metric-icon customers">
                        <i class="fas fa-users"></i>
                    </div>
                    <div class="metric-content">
                        <h3>${reportData.totalCustomers != null ? reportData.totalCustomers : '0'}</h3>
                        <p>Total Customers</p>
                        <div class="metric-trend up">
                            <i class="fas fa-arrow-up"></i>
                            <span>Registered</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Charts Section -->
            <div class="charts-grid">
                <!-- Revenue Chart -->
                <div class="chart-card large">
                    <div class="card-header">
                        <h3>Monthly Revenue</h3>
                        <div class="chart-controls">
                            <select id="revenuePeriod" class="form-select small">
                                <option value="6m">Last 6 Months</option>
                                <option value="1y">Last 1 Year</option>
                                <option value="2y">Last 2 Years</option>
                            </select>
                        </div>
                    </div>
                    <div class="chart-container">
                        <canvas id="revenueChart"></canvas>
                    </div>
                </div>

                <!-- Service Distribution -->
                <div class="chart-card">
                    <div class="card-header">
                        <h3>Service Distribution</h3>
                    </div>
                    <div class="chart-container">
                        <canvas id="serviceDistributionChart"></canvas>
                    </div>
                </div>

                <!-- Service Status -->
                <div class="chart-card">
                    <div class="card-header">
                        <h3>Service Status</h3>
                    </div>
                    <div class="chart-container">
                        <canvas id="statusChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- Detailed Reports Table -->
            <div class="reports-table-section">
                <div class="section-header">
                    <h3>Recent Service Details</h3>
                    <div class="table-controls">
                        <input type="text" id="searchTable" placeholder="Search services..." class="form-input small">
                        <select id="filterStatus" class="form-select small">
                            <option value="">All Status</option>
                            <option value="pending">Pending</option>
                            <option value="in_progress">In Progress</option>
                            <option value="completed">Completed</option>
                        </select>
                    </div>
                </div>
                
                <div class="table-container">
                    <table class="data-table" id="servicesTable">
                        <thead>
                            <tr>
                                <th>Token #</th>
                                <th>Service Type</th>
                                <th>Vehicle</th>
                                <th>Status</th>
                                <th>Cost</th>
                                <th>Created</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                                List<ServiceRequest> recentServices = (List<ServiceRequest>) request.getAttribute("recentServices");
                                if (recentServices != null && !recentServices.isEmpty()) {
                                    for (ServiceRequest service : recentServices) {
                            %>
                            <tr>
                                <td>#<%= service.getTokenNumber() != null ? service.getTokenNumber() : "N/A" %></td>
                                <td><%= service.getServiceType() %></td>
                                <td><%= service.getVehicleNumber() != null ? service.getVehicleNumber() : "N/A" %></td>
                                <td>
                                    <span class="status-badge status-<%= service.getStatus() != null ? service.getStatus().toLowerCase() : "pending" %>">
                                        <%= service.getStatus() != null ? service.getStatus() : "Pending" %>
                                    </span>
                                </td>
                                <td>$<%= service.getEstimatedCost() != null ? service.getEstimatedCost() : "0.00" %></td>
                                <td><%= service.getCreatedAt() != null ? service.getCreatedAt().toString().substring(0, 16) : "N/A" %></td>
                            </tr>
                            <% 
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="6" style="text-align: center; padding: 2rem;">
                                    <div class="empty-state">
                                        <i class="fas fa-inbox"></i>
                                        <p>No service records found</p>
                                    </div>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
                
                <div class="table-footer">
                    <div class="table-info">
                        Showing <span id="visibleRows">${recentServices != null ? recentServices.size() : 0}</span> of ${recentServices != null ? recentServices.size() : 0} services
                    </div>
                </div>
            </div>

            <% } else { %>
            <div class="error-state">
                <i class="fas fa-exclamation-triangle"></i>
                <h3>Unable to Load Reports</h3>
                <p>There was an error generating the report data. Please try again later.</p>
                <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-primary" style="margin-top: 1rem;">
                    <i class="fas fa-arrow-left"></i>
                    Back to Dashboard
                </a>
            </div>
            <% } %>
        </main>
    </div>

    <script src="${pageContext.request.contextPath}/js/dashboard.js"></script>
    <script src="${pageContext.request.contextPath}/js/reports.js"></script>
</body>
</html>