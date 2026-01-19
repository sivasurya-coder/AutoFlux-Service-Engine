<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Service Queue - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/dashboard.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
</head>
<body>
    <div class="dashboard-container">
        <!-- Header (Same as dashboard) -->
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
                    <h1>Service Queue Management</h1>
                    <p>Manage and track all service requests</p>
                    <div class="header-stats">
                        <div class="stat-badge">
                            <i class="fas fa-list-ol"></i>
                            <span>Total in Queue: ${totalQueue}</span>
                        </div>
                        <div class="stat-badge">
                            <i class="fas fa-clock"></i>
                            <span>Pending: ${pendingServices.size()}</span>
                        </div>
                    </div>
                </div>
                <div class="header-actions">
                    <a href="${pageContext.request.contextPath}/add-services" class="btn btn-primary">
                        <i class="fas fa-plus"></i>
                        Add New Service
                    </a>
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i>
                        Back to Dashboard
                    </a>
                </div>
            </div>

            <!-- Service Queue Tabs -->
            <div class="queue-tabs">
                <div class="tabs-header">
                    <button class="tab-btn active" data-tab="all">All Services</button>
                    <button class="tab-btn" data-tab="pending">Pending (${pendingServices.size()})</button>
                    <button class="tab-btn" data-tab="inProgress">In Progress (${inProgressServices.size()})</button>
                </div>

                <!-- All Services Tab -->
                <div class="tab-content active" id="all-tab">
                    <div class="service-grid">
                        <% 
                            List<ServiceRequest> allServices = (List<ServiceRequest>) request.getAttribute("allServices");
                            if (allServices != null && !allServices.isEmpty()) {
                                for (ServiceRequest service : allServices) {
                        %>
                        <div class="service-card" data-service-id="<%= service.getId() %>">
                            <div class="service-header">
                                <div class="service-meta">
                                    <span class="token-number">#<%= service.getTokenNumber() != null ? service.getTokenNumber() : "N/A" %></span>
                                    <span class="priority-badge priority-<%= service.getPriority() %>">
                                        <%= service.getPriority() %>
                                    </span>
                                </div>
                                <div class="service-actions">
                                    <button class="btn-icon" onclick="openEditModal(<%= service.getId() %>)">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                </div>
                            </div>
                            
                            <div class="service-body">
                                <h4 class="service-type"><%= service.getServiceType() %></h4>
                                <p class="service-description"><%= service.getProblemDescription() %></p>
                                
                                <div class="service-details">
                                    <div class="detail-item">
                                        <i class="fas fa-car"></i>
                                        <span><%= service.getVehicleNumber() != null ? service.getVehicleNumber() : "N/A" %></span>
                                    </div>
                                    <div class="detail-item">
                                        <i class="fas fa-user"></i>
                                        <span><%= service.getAssignedStaffName() != null ? service.getAssignedStaffName() : "Unassigned" %></span>
                                    </div>
                                    <div class="detail-item">
                                        <i class="fas fa-dollar-sign"></i>
                                        <span>$<%= service.getEstimatedCost() != null ? service.getEstimatedCost() : "0.00" %></span>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="service-footer">
                                <div class="status-section">
                                    <select class="status-select" onchange="updateServiceStatus(<%= service.getId() %>, this.value)">
                                        <option value="pending" <%= "pending".equals(service.getStatus()) ? "selected" : "" %>>Pending</option>
                                        <option value="in_progress" <%= "in_progress".equals(service.getStatus()) ? "selected" : "" %>>In Progress</option>
                                        <option value="completed" <%= "completed".equals(service.getStatus()) ? "selected" : "" %>>Completed</option>
                                        <option value="cancelled" <%= "cancelled".equals(service.getStatus()) ? "selected" : "" %>>Cancelled</option>
                                    </select>
                                </div>
                                <div class="time-info">
                                    <span class="time-text">
                                        <i class="fas fa-clock"></i>
                                        <%= service.getCreatedAt() != null ? service.getCreatedAt().toString().substring(0, 16) : "N/A" %>
                                    </span>
                                </div>
                            </div>
                        </div>
                        <% 
                                }
                            } else {
                        %>
                        <div class="empty-state">
                            <i class="fas fa-inbox"></i>
                            <h3>No Service Requests</h3>
                            <p>There are no service requests in the queue yet.</p>
                            <a href="${pageContext.request.contextPath}/add-services" class="btn btn-primary">
                                <i class="fas fa-plus"></i>
                                Add First Service
                            </a>
                        </div>
                        <% } %>
                    </div>
                </div>

                <!-- Pending Services Tab -->
                <div class="tab-content" id="pending-tab">
                    <!-- Similar content structure for pending services -->
                </div>

                <!-- In Progress Services Tab -->
                <div class="tab-content" id="inProgress-tab">
                    <!-- Similar content structure for in-progress services -->
                </div>
            </div>
        </main>
    </div>

    <!-- Edit Service Modal -->
    <div class="modal" id="editServiceModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Edit Service Request</h3>
                <button class="modal-close" onclick="closeEditModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body">
                <form id="editServiceForm" method="post" action="${pageContext.request.contextPath}/manage-queue">
                    <input type="hidden" name="action" value="updateStatus">
                    <input type="hidden" name="serviceId" id="editServiceId">
                    
                    <div class="form-group">
                        <label for="editStatus">Status</label>
                        <select id="editStatus" name="status" class="form-select">
                            <option value="pending">Pending</option>
                            <option value="in_progress">In Progress</option>
                            <option value="completed">Completed</option>
                            <option value="cancelled">Cancelled</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label for="editAssignedStaff">Assign Staff</label>
                        <select id="editAssignedStaff" name="assignedStaff" class="form-select">
                            <option value="">Unassigned</option>
                            <!-- Populate with staff from database -->
                        </select>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary" onclick="closeEditModal()">Cancel</button>
                        <button type="submit" class="btn btn-primary">Update Service</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/manage-queue.js"></script>
</body>
</html>