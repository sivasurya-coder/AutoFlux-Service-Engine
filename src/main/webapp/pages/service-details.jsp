<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.text.SimpleDateFormat, java.text.DecimalFormat" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
        return;
    }
    
    ServiceRequest serviceRequest = (ServiceRequest) request.getAttribute("serviceRequest");
    if (serviceRequest == null) {
        response.sendRedirect("services?error=Service request not found");
        return;
    }
    
    // Check if service belongs to user
    if (serviceRequest.getUserId() != user.getId()) {
        response.sendRedirect("services?error=Access denied");
        return;
    }
    
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy");
    SimpleDateFormat timeFormat = new SimpleDateFormat("hh:mm a");
    DecimalFormat currencyFormat = new DecimalFormat("$#,##0.00");
    
    String status = serviceRequest.getStatus();
    String statusClass = "";
    String statusIcon = "";
    
    switch(status) {
        case "pending":
            statusClass = "warning";
            statusIcon = "fa-clock";
            break;
        case "in_progress":
            statusClass = "info";
            statusIcon = "fa-sync-alt";
            break;
        case "completed":
            statusClass = "success";
            statusIcon = "fa-check-circle";
            break;
        case "cancelled":
            statusClass = "error";
            statusIcon = "fa-times-circle";
            break;
        default:
            statusClass = "secondary";
            statusIcon = "fa-question-circle";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Service Details - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/customer-dashboard.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .service-details-container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .service-header {
            background: var(--surface);
            border-radius: 12px;
            padding: 2rem;
            box-shadow: var(--shadow);
            margin-bottom: 2rem;
        }
        
        .service-id {
            color: var(--text-muted);
            font-size: 0.875rem;
            margin-bottom: 0.5rem;
        }
        
        .service-title {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
        }
        
        .service-title h1 {
            font-size: 1.5rem;
            color: var(--text-primary);
        }
        
        .status-badge-large {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-weight: 600;
            text-transform: capitalize;
        }
        
        .status-badge-large.warning {
            background: #fef3c7;
            color: #92400e;
        }
        
        .status-badge-large.info {
            background: #dbeafe;
            color: #1e40af;
        }
        
        .status-badge-large.success {
            background: #d1fae5;
            color: #065f46;
        }
        
        .status-badge-large.error {
            background: #fee2e2;
            color: #991b1b;
        }
        
        .service-info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        
        .info-card {
            background: var(--surface);
            border-radius: 8px;
            padding: 1.5rem;
            box-shadow: var(--shadow);
        }
        
        .info-card h3 {
            color: var(--text-secondary);
            font-size: 0.875rem;
            margin-bottom: 0.5rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .info-card p {
            color: var(--text-primary);
            font-size: 1.125rem;
            font-weight: 600;
            margin: 0;
        }
        
        .cost-card {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-dark));
            color: white;
            border-radius: 8px;
            padding: 1.5rem;
            box-shadow: var(--shadow);
        }
        
        .cost-card h3 {
            font-size: 0.875rem;
            margin-bottom: 0.5rem;
            opacity: 0.9;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .cost-card p {
            font-size: 1.5rem;
            font-weight: 700;
            margin: 0;
        }
        
        .service-description {
            background: var(--surface);
            border-radius: 8px;
            padding: 1.5rem;
            box-shadow: var(--shadow);
            margin-bottom: 2rem;
        }
        
        .service-description h3 {
            color: var(--text-primary);
            margin-bottom: 1rem;
        }
        
        .service-description p {
            color: var(--text-secondary);
            line-height: 1.6;
            white-space: pre-wrap;
        }
        
        .timeline {
            position: relative;
            padding-left: 2rem;
            margin-bottom: 2rem;
        }
        
        .timeline::before {
            content: '';
            position: absolute;
            left: 7px;
            top: 0;
            bottom: 0;
            width: 2px;
            background: var(--border);
        }
        
        .timeline-item {
            position: relative;
            margin-bottom: 1.5rem;
        }
        
        .timeline-item:last-child {
            margin-bottom: 0;
        }
        
        .timeline-marker {
            position: absolute;
            left: -2rem;
            top: 0;
            width: 16px;
            height: 16px;
            border-radius: 50%;
            background: var(--primary-color);
            border: 3px solid var(--surface);
        }
        
        .timeline-content {
            background: var(--surface);
            border-radius: 8px;
            padding: 1rem;
            box-shadow: var(--shadow);
        }
        
        .timeline-date {
            color: var(--text-muted);
            font-size: 0.875rem;
            margin-bottom: 0.25rem;
        }
        
        .timeline-text {
            color: var(--text-primary);
            font-weight: 500;
        }
        
        .action-buttons {
            display: flex;
            gap: 1rem;
            justify-content: flex-end;
            margin-top: 2rem;
        }
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }
        
        .progress-bar-container {
            margin: 2rem 0;
        }
        
        .progress-bar {
            height: 8px;
            background: var(--border);
            border-radius: 4px;
            overflow: hidden;
            margin-bottom: 0.5rem;
        }
        
        .progress-fill {
            height: 100%;
            background: var(--primary-color);
            border-radius: 4px;
            transition: width 0.5s ease;
        }
        
        .progress-text {
            display: flex;
            justify-content: space-between;
            color: var(--text-secondary);
            font-size: 0.875rem;
        }
        
        .assigned-mechanic {
            display: flex;
            align-items: center;
            gap: 1rem;
            background: var(--surface);
            padding: 1rem;
            border-radius: 8px;
            margin-top: 1rem;
        }
        
        .mechanic-avatar {
            width: 3rem;
            height: 3rem;
            background: var(--primary-color);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 600;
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
                <a href="${pageContext.request.contextPath}/services" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-arrow-left"></i>
                    </div>
                    <span class="nav-text">Back to Services</span>
                </a>
                <a href="${pageContext.request.contextPath}/customer-dashboard" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-home"></i>
                    </div>
                    <span class="nav-text">Dashboard</span>
                </a>
            </nav>
        </aside>

        <main class="main-content">
            <div class="page-header">
                <h1>Service Request Details</h1>
                <button class="btn btn-secondary" onclick="history.back()">
                    <i class="fas fa-arrow-left"></i> Back
                </button>
            </div>
            
            <div class="service-details-container">
                <!-- Service Header -->
                <div class="service-header">
                    <div class="service-id">
                        Token: <strong><%= serviceRequest.getTokenNumber() != null ? serviceRequest.getTokenNumber() : "N/A" %></strong>
                    </div>
                    <div class="service-title">
                        <h1><%= serviceRequest.getServiceType() %></h1>
                        <div class="status-badge-large <%= statusClass %>">
                            <i class="fas <%= statusIcon %>"></i>
                            <%= status.replace("_", " ") %>
                        </div>
                    </div>
                    
                    <!-- Progress Bar -->
                    <div class="progress-bar-container">
                        <div class="progress-bar">
                            <%
                                int progressWidth = 0;
                                switch(status) {
                                    case "pending": progressWidth = 25; break;
                                    case "in_progress": progressWidth = 65; break;
                                    case "completed": progressWidth = 100; break;
                                    case "cancelled": progressWidth = 100; break;
                                    default: progressWidth = 0;
                                }
                            %>
                            <div class="progress-fill" style="width: <%= progressWidth %>%"></div>
                        </div>
                        <div class="progress-text">
                            <span>Submitted</span>
                            <span><%= status.replace("_", " ") %></span>
                        </div>
                    </div>
                </div>
                
                <!-- Service Information Grid -->
                <div class="service-info-grid">
                    <div class="info-card">
                        <h3>Vehicle</h3>
                        <p>
                            <%= serviceRequest.getBrand() != null ? serviceRequest.getBrand() : "N/A" %> 
                            <%= serviceRequest.getModel() != null ? serviceRequest.getModel() : "" %>
                        </p>
                        <p style="font-size: 0.875rem; color: var(--text-muted); margin-top: 0.25rem;">
                            <%= serviceRequest.getVehicleNumber() != null ? serviceRequest.getVehicleNumber() : "No Plate" %>
                        </p>
                    </div>
                    
                    <div class="info-card">
                        <h3>Submitted Date</h3>
                        <p><%= serviceRequest.getCreatedAt() != null ? dateFormat.format(serviceRequest.getCreatedAt()) : "N/A" %></p>
                    </div>
                    
                    <div class="info-card">
                        <h3>Priority</h3>
                        <p style="text-transform: capitalize;"><%= serviceRequest.getPriority() != null ? serviceRequest.getPriority() : "Medium" %></p>
                    </div>
                    
                    <div class="cost-card">
                        <h3>Total Cost</h3>
                        <p>
                            <% if(serviceRequest.getActualCost() != null && serviceRequest.getActualCost() > 0) { %>
                                <%= currencyFormat.format(serviceRequest.getActualCost()) %>
                            <% } else if(serviceRequest.getEstimatedCost() != null && serviceRequest.getEstimatedCost() > 0) { %>
                                <%= currencyFormat.format(serviceRequest.getEstimatedCost()) %>*
                                <span style="font-size: 0.875rem; opacity: 0.8;">(Estimated)</span>
                            <% } else { %>
                                Pending
                            <% } %>
                        </p>
                    </div>
                </div>
                
                <!-- Problem Description -->
                <div class="service-description">
                    <h3>Problem Description</h3>
                    <p><%= serviceRequest.getProblemDescription() != null ? serviceRequest.getProblemDescription() : "No description provided." %></p>
                </div>
                
                <!-- Service Timeline -->
                <div class="info-card">
                    <h3>Service Timeline</h3>
                    <div class="timeline">
                        <div class="timeline-item">
                            <div class="timeline-marker"></div>
                            <div class="timeline-content">
                                <div class="timeline-date">
                                    <%= serviceRequest.getCreatedAt() != null ? 
                                        dateFormat.format(serviceRequest.getCreatedAt()) + " at " + timeFormat.format(serviceRequest.getCreatedAt()) : "Recently" %>
                                </div>
                                <div class="timeline-text">Service request submitted</div>
                            </div>
                        </div>
                        
                        <% if("in_progress".equals(status) || "completed".equals(status)) { %>
                        <div class="timeline-item">
                            <div class="timeline-marker"></div>
                            <div class="timeline-content">
                                <div class="timeline-date">
                                    <%= serviceRequest.getUpdatedAt() != null && !serviceRequest.getUpdatedAt().equals(serviceRequest.getCreatedAt()) ? 
                                        dateFormat.format(serviceRequest.getUpdatedAt()) + " at " + timeFormat.format(serviceRequest.getUpdatedAt()) : "In progress" %>
                                </div>
                                <div class="timeline-text">Service started by mechanic</div>
                            </div>
                        </div>
                        <% } %>
                        
                        <% if("completed".equals(status) && serviceRequest.getUpdatedAt() != null) { %>
                        <div class="timeline-item">
                            <div class="timeline-marker"></div>
                            <div class="timeline-content">
                                <div class="timeline-date">
                                    <%= dateFormat.format(serviceRequest.getUpdatedAt()) + " at " + timeFormat.format(serviceRequest.getUpdatedAt()) %>
                                </div>
                                <div class="timeline-text">Service completed successfully</div>
                            </div>
                        </div>
                        <% } %>
                    </div>
                </div>
                
                <!-- Assigned Mechanic (if any) -->
                <% if(serviceRequest.getAssignedStaffName() != null) { %>
                <div class="info-card">
                    <h3>Assigned Mechanic</h3>
                    <div class="assigned-mechanic">
                        <div class="mechanic-avatar">
                            <%= serviceRequest.getAssignedStaffName().substring(0, 1).toUpperCase() %>
                        </div>
                        <div>
                            <strong><%= serviceRequest.getAssignedStaffName() %></strong>
                            <p style="color: var(--text-muted); margin: 0; font-size: 0.875rem;">Certified Technician</p>
                        </div>
                    </div>
                </div>
                <% } %>
                
                <!-- Action Buttons -->
                <div class="action-buttons">
                    <% if("pending".equals(status) || "in_progress".equals(status)) { %>
                    <form action="${pageContext.request.contextPath}/services" method="post" style="display: inline;">
                        <input type="hidden" name="action" value="cancel">
                        <input type="hidden" name="id" value="<%= serviceRequest.getId() %>">
                        <button type="button" class="btn btn-danger" onclick="cancelService()">
                            <i class="fas fa-times"></i> Cancel Service
                        </button>
                    </form>
                    <% } %>
                    
                    <button class="btn btn-secondary" onclick="window.print()">
                        <i class="fas fa-print"></i> Print Details
                    </button>
                    
                    <a href="${pageContext.request.contextPath}/services?action=history" class="btn btn-primary">
                        <i class="fas fa-history"></i> View All Services
                    </a>
                </div>
            </div>
        </main>
    </div>

    <script>
        function cancelService() {
            if (confirm('Are you sure you want to cancel this service request?')) {
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = '${pageContext.request.contextPath}/services';
                
                const actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'action';
                actionInput.value = 'cancel';
                form.appendChild(actionInput);
                
                const idInput = document.createElement('input');
                idInput.type = 'hidden';
                idInput.name = 'id';
                idInput.value = '<%= serviceRequest.getId() %>';
                form.appendChild(idInput);
                
                document.body.appendChild(form);
                form.submit();
            }
        }
        
        // Auto-refresh if service is in progress
        <% if("in_progress".equals(status)) { %>
        setTimeout(function() {
            window.location.reload();
        }, 30000); // Refresh every 30 seconds
        <% } %>
    </script>
</body>
</html>