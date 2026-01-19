<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Team Management - AutoFlux</title>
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
                    <h1>Team Management</h1>
                    <p>Manage staff members and mechanics</p>
                    <div class="header-stats">
                        <div class="stat-badge">
                            <i class="fas fa-users"></i>
                            <span>Total Staff: ${totalStaff}</span>
                        </div>
                        <div class="stat-badge">
                            <i class="fas fa-tools"></i>
                            <span>Mechanics: ${totalMechanics}</span>
                        </div>
                    </div>
                </div>
                <div class="header-actions">
                    <button class="btn btn-primary" onclick="openAddStaffModal()">
                        <i class="fas fa-user-plus"></i>
                        Add Team Member
                    </button>
                    <a href="${pageContext.request.contextPath}/dashboard" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i>
                        Back to Dashboard
                    </a>
                </div>
            </div>

            <!-- Team Tabs -->
            <div class="team-tabs">
                <div class="tabs-header">
                    <button class="tab-btn active" data-tab="all">All Team Members</button>
                    <button class="tab-btn" data-tab="staff">Staff (${totalStaff})</button>
                    <button class="tab-btn" data-tab="mechanics">Mechanics (${totalMechanics})</button>
                </div>

                <!-- All Team Members Tab -->
                <div class="tab-content active" id="all-tab">
                    <div class="team-grid">
                        <% 
                            List<User> allTeamMembers = (List<User>) request.getAttribute("allTeamMembers");
                            if (allTeamMembers != null && !allTeamMembers.isEmpty()) {
                                for (User member : allTeamMembers) {
                        %>
                        <div class="team-card" data-user-id="<%= member.getId() %>">
                            <div class="team-card-header">
                                <div class="member-avatar">
                                    <%= member.getUsername().substring(0, 2).toUpperCase() %>
                                </div>
                                <div class="member-actions">
                                    <button class="btn-icon" onclick="openEditModal(<%= member.getId() %>)">
                                        <i class="fas fa-edit"></i>
                                    </button>
                                    <button class="btn-icon danger" onclick="confirmDelete(<%= member.getId() %>)">
                                        <i class="fas fa-trash"></i>
                                    </button>
                                </div>
                            </div>
                            
                            <div class="team-card-body">
                                <h4 class="member-name"><%= member.getUsername() %></h4>
                                <p class="member-email"><%= member.getEmail() %></p>
                                
                                <div class="member-details">
                                    <div class="detail-item">
                                        <i class="fas fa-briefcase"></i>
                                        <span class="role-badge role-<%= member.getRole() %>">
                                            <%= member.getRole() %>
                                        </span>
                                    </div>
                                    <% if (member.getPhone() != null && !member.getPhone().isEmpty()) { %>
                                    <div class="detail-item">
                                        <i class="fas fa-phone"></i>
                                        <span><%= member.getPhone() %></span>
                                    </div>
                                    <% } %>
                                </div>
                            </div>
                            
                            <div class="team-card-footer">
                                <div class="member-stats">
                                    <div class="stat">
                                        <span class="stat-number">12</span>
                                        <span class="stat-label">Services</span>
                                    </div>
                                    <div class="stat">
                                        <span class="stat-number">95%</span>
                                        <span class="stat-label">Rating</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <% 
                                }
                            } else {
                        %>
                        <div class="empty-state">
                            <i class="fas fa-users"></i>
                            <h3>No Team Members</h3>
                            <p>Get started by adding your first team member.</p>
                            <button class="btn btn-primary" onclick="openAddStaffModal()">
                                <i class="fas fa-user-plus"></i>
                                Add First Member
                            </button>
                        </div>
                        <% } %>
                    </div>
                </div>

                <!-- Staff Tab -->
                <div class="tab-content" id="staff-tab">
                    <div class="team-grid">
                        <% 
                            List<User> staffMembers = (List<User>) request.getAttribute("staffMembers");
                            if (staffMembers != null && !staffMembers.isEmpty()) {
                                for (User staff : staffMembers) {
                        %>
                        <div class="team-card">
                            <!-- Similar card structure for staff -->
                        </div>
                        <% 
                                }
                            }
                        %>
                    </div>
                </div>

                <!-- Mechanics Tab -->
                <div class="tab-content" id="mechanics-tab">
                    <div class="team-grid">
                        <% 
                            List<User> mechanics = (List<User>) request.getAttribute("mechanics");
                            if (mechanics != null && !mechanics.isEmpty()) {
                                for (User mechanic : mechanics) {
                        %>
                        <div class="team-card">
                            <!-- Similar card structure for mechanics -->
                        </div>
                        <% 
                                }
                            }
                        %>
                    </div>
                </div>
            </div>
        </main>
    </div>

    <!-- Add Staff Modal -->
    <div class="modal" id="addStaffModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Add Team Member</h3>
                <button class="modal-close" onclick="closeAddStaffModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body">
                <form id="addStaffForm" method="post" action="${pageContext.request.contextPath}/staff-management">
                    <input type="hidden" name="action" value="addStaff">
                    
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="newUsername">Username *</label>
                            <input type="text" id="newUsername" name="username" required class="form-input">
                        </div>
                        
                        <div class="form-group">
                            <label for="newEmail">Email Address *</label>
                            <input type="email" id="newEmail" name="email" required class="form-input">
                        </div>
                        
                        <div class="form-group">
                            <label for="newPassword">Password *</label>
                            <input type="password" id="newPassword" name="password" required class="form-input">
                        </div>
                        
                        <div class="form-group">
                            <label for="newRole">Role *</label>
                            <select id="newRole" name="role" required class="form-select">
                                <option value="staff">Staff Member</option>
                                <option value="mechanic">Mechanic</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="newPhone">Phone Number</label>
                            <input type="tel" id="newPhone" name="phone" class="form-input">
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary" onclick="closeAddStaffModal()">Cancel</button>
                        <button type="submit" class="btn btn-primary">Add Member</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Edit Staff Modal -->
    <div class="modal" id="editStaffModal">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Edit Team Member</h3>
                <button class="modal-close" onclick="closeEditStaffModal()">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            <div class="modal-body">
                <form id="editStaffForm" method="post" action="${pageContext.request.contextPath}/staff-management">
                    <input type="hidden" name="action" value="updateStaff">
                    <input type="hidden" name="userId" id="editUserId">
                    
                    <div class="form-grid">
                        <div class="form-group">
                            <label for="editUsername">Username *</label>
                            <input type="text" id="editUsername" name="username" required class="form-input">
                        </div>
                        
                        <div class="form-group">
                            <label for="editEmail">Email Address *</label>
                            <input type="email" id="editEmail" name="email" required class="form-input">
                        </div>
                        
                        <div class="form-group">
                            <label for="editRole">Role *</label>
                            <select id="editRole" name="role" required class="form-select">
                                <option value="staff">Staff Member</option>
                                <option value="mechanic">Mechanic</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="editPhone">Phone Number</label>
                            <input type="tel" id="editPhone" name="phone" class="form-input">
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary" onclick="closeEditStaffModal()">Cancel</button>
                        <button type="submit" class="btn btn-primary">Update Member</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/staff-management.js"></script>
</body>
</html>