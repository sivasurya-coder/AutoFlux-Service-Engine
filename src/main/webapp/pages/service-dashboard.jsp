<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*, java.text.DecimalFormat" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
        return;
    }
    
    List<ServiceRequest> activeServices = (List<ServiceRequest>) request.getAttribute("activeServices");
    if (activeServices == null) activeServices = new ArrayList<>();
    
    DecimalFormat currencyFormat = new DecimalFormat("$#,##0.00");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Services - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/customer-dashboard.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }
        
        .quick-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .stat-card {
            background: var(--surface);
            padding: 1.5rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            text-align: center;
        }
        
        .stat-card i {
            font-size: 2rem;
            margin-bottom: 1rem;
        }
        
        .stat-card .count {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }
        
        .stat-card .label {
            color: var(--text-secondary);
            font-size: 0.875rem;
        }
        
        .service-tabs {
            display: flex;
            border-bottom: 1px solid var(--border);
            margin-bottom: 2rem;
        }
        
        .service-tab {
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
        
        .service-tab:hover {
            color: var(--primary-color);
        }
        
        .service-tab.active {
            color: var(--primary-color);
            border-bottom-color: var(--primary-color);
        }
        
        .services-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 1.5rem;
        }
        
        .service-card {
            background: var(--surface);
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: var(--shadow);
            transition: all 0.3s ease;
            border: 1px solid transparent;
        }
        
        .service-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-lg);
            border-color: var(--primary-color);
        }
        
        .service-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }
        
        .service-title h3 {
            margin: 0 0 0.5rem 0;
            color: var(--text-primary);
        }
        
        .service-meta {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 0.875rem;
            color: var(--text-secondary);
        }
        
        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.25rem;
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: capitalize;
        }
        
        .status-pending {
            background: #fef3c7;
            color: #92400e;
        }
        
        .status-in_progress {
            background: #dbeafe;
            color: #1e40af;
        }
        
        .status-completed {
            background: #d1fae5;
            color: #065f46;
        }
        
        .service-vehicle {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 1rem;
            padding: 1rem;
            background: var(--background);
            border-radius: 8px;
        }
        
        .vehicle-icon-small {
            width: 2rem;
            height: 2rem;
            background: var(--primary-color);
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
        }
        
        .vehicle-info-small h4 {
            margin: 0 0 0.25rem 0;
            font-size: 0.875rem;
        }
        
        .vehicle-info-small p {
            margin: 0;
            font-size: 0.75rem;
            color: var(--text-secondary);
        }
        
        .service-progress {
            margin: 1.5rem 0;
        }
        
        .progress-label {
            display: flex;
            justify-content: space-between;
            margin-bottom: 0.5rem;
            font-size: 0.875rem;
        }
        
        .progress-bar {
            height: 8px;
            background: var(--background);
            border-radius: 4px;
            overflow: hidden;
        }
        
        .progress-fill {
            height: 100%;
            background: var(--primary-color);
            border-radius: 4px;
            width: 0%;
            transition: width 1s ease;
        }
        
        .service-actions {
            display: flex;
            gap: 0.5rem;
            margin-top: 1.5rem;
        }
        
        .service-cost {
            text-align: right;
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--text-primary);
            margin: 1rem 0;
        }
        
        .empty-state {
            text-align: center;
            padding: 3rem 2rem;
            grid-column: 1 / -1;
        }
        
        .empty-state i {
            font-size: 4rem;
            color: var(--text-muted);
            margin-bottom: 1rem;
            opacity: 0.5;
        }
        
        .empty-state h3 {
            color: var(--text-secondary);
            margin-bottom: 0.5rem;
        }
        
        .empty-state p {
            color: var(--text-muted);
            margin-bottom: 1.5rem;
        }
        
        .upcoming-services {
            background: var(--surface);
            border-radius: 12px;
            padding: 1.5rem;
            margin-top: 2rem;
        }
        
        .upcoming-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }
        
        .upcoming-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 1rem;
            border-bottom: 1px solid var(--border);
        }
        
        .upcoming-item:last-child {
            border-bottom: none;
        }
        
        .upcoming-info h4 {
            margin: 0 0 0.25rem 0;
            font-size: 1rem;
        }
        
        .upcoming-info p {
            margin: 0;
            font-size: 0.875rem;
            color: var(--text-secondary);
        }
        
        .upcoming-date {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: var(--text-secondary);
            font-size: 0.875rem;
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
                        <i class="fas fa-home"></i>
                    </div>
                    <span class="nav-text">Dashboard</span>
                </a>
                <a href="${pageContext.request.contextPath}/vehicles" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-car"></i>
                    </div>
                    <span class="nav-text">My Vehicles</span>
                </a>
                <a href="${pageContext.request.contextPath}/services" class="nav-item active">
                    <div class="nav-icon">
                        <i class="fas fa-tools"></i>
                    </div>
                    <span class="nav-text">Services</span>
                </a>
                <a href="${pageContext.request.contextPath}/services?action=history" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-history"></i>
                    </div>
                    <span class="nav-text">History</span>
                </a>
            </nav>
        </aside>

        <main class="main-content">
            <div class="page-header">
                <h1>Services</h1>
                <a href="${pageContext.request.contextPath}/services?action=new" class="btn btn-primary">
                    <i class="fas fa-plus"></i> New Service Request
                </a>
            </div>
            
            <!-- Quick Stats -->
            <div class="quick-stats">
                <div class="stat-card">
                    <i class="fas fa-clock" style="color: var(--warning);"></i>
                    <div class="count">
                        <%= activeServices.stream().filter(s -> "pending".equals(s.getStatus())).count() %>
                    </div>
                    <div class="label">Pending Services</div>
                </div>
                
                <div class="stat-card">
                    <i class="fas fa-tools" style="color: var(--primary-color);"></i>
                    <div class="count">
                        <%= activeServices.stream().filter(s -> "in_progress".equals(s.getStatus())).count() %>
                    </div>
                    <div class="label">In Progress</div>
                </div>
                
                <div class="stat-card">
                    <i class="fas fa-check-circle" style="color: var(--success);"></i>
                    <div class="count">
                        <%= activeServices.stream().filter(s -> "completed".equals(s.getStatus())).count() %>
                    </div>
                    <div class="label">Completed</div>
                </div>
                
                <div class="stat-card">
                    <i class="fas fa-dollar-sign" style="color: var(--info);"></i>
                    <%
                        double totalSpent = activeServices.stream()
                            .filter(s -> "completed".equals(s.getStatus()))
                            .mapToDouble(s -> s.getActualCost() != null ? s.getActualCost() : 0)
                            .sum();
                    %>
                    <div class="count"><%= currencyFormat.format(totalSpent) %></div>
                    <div class="label">Total Spent</div>
                </div>
            </div>
            
            <!-- Tabs -->
            <div class="service-tabs">
                <button class="service-tab active" onclick="filterServices('active')">
                    Active Services
                </button>
                <button class="service-tab" onclick="filterServices('pending')">
                    Pending
                </button>
                <button class="service-tab" onclick="filterServices('completed')">
                    Completed
                </button>
            </div>
            
            <!-- Services Grid -->
            <div class="services-grid">
                <% if (activeServices.isEmpty()) { %>
                    <div class="empty-state">
                        <i class="fas fa-tools"></i>
                        <h3>No Active Services</h3>
                        <p>Book your first service to get started</p>
                        <a href="${pageContext.request.contextPath}/services?action=new" class="btn btn-primary">
                            <i class="fas fa-plus"></i> Book a Service
                        </a>
                    </div>
                <% } else { 
                    for (ServiceRequest service : activeServices) { 
                        String status = service.getStatus();
                        String statusClass = "status-" + status;
                        int progress = 0;
                        
                        if ("pending".equals(status)) progress = 30;
                        else if ("in_progress".equals(status)) progress = 70;
                        else if ("completed".equals(status)) progress = 100;
                %>
                    <div class="service-card" data-status="<%= status %>">
                        <div class="service-header">
                            <div class="service-title">
                                <h3><%= service.getServiceType() != null ? service.getServiceType() : "General Service" %></h3>
                                <div class="service-meta">
                                    <span class="status-badge <%= statusClass %>">
                                        <i class="fas fa-circle" style="font-size: 0.5rem;"></i>
                                        <%= status.replace("_", " ") %>
                                    </span>
                                    <span>•</span>
                                    <span><i class="far fa-calendar"></i> <%= service.getCreatedAt() != null ? 
                                        new java.text.SimpleDateFormat("MMM dd, yyyy").format(service.getCreatedAt()) : "N/A" %></span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="service-vehicle">
                            <div class="vehicle-icon-small">
                                <i class="fas fa-car-side"></i>
                            </div>
                            <div class="vehicle-info-small">
                                <h4><%= service.getBrand() != null ? service.getBrand() : "Vehicle" %></h4>
                                <p><%= service.getVehicleNumber() != null ? service.getVehicleNumber() : "No plate" %></p>
                            </div>
                        </div>
                        
                        <div class="service-progress">
                            <div class="progress-label">
                                <span>Service Progress</span>
                                <span><%= progress %>%</span>
                            </div>
                            <div class="progress-bar">
                                <div class="progress-fill" style="width: <%= progress %>%"></div>
                            </div>
                        </div>
                        
                        <% if (service.getProblemDescription() != null && !service.getProblemDescription().isEmpty()) { %>
                        <div style="margin: 1rem 0;">
                            <p style="color: var(--text-secondary); font-size: 0.875rem; line-height: 1.5;">
                                <%= service.getProblemDescription().length() > 100 ? 
                                    service.getProblemDescription().substring(0, 100) + "..." : 
                                    service.getProblemDescription() %>
                            </p>
                        </div>
                        <% } %>
                        
                        <div class="service-cost">
                            <% if (service.getActualCost() != null && service.getActualCost() > 0) { %>
                                <%= currencyFormat.format(service.getActualCost()) %>
                            <% } else if (service.getEstimatedCost() != null && service.getEstimatedCost() > 0) { %>
                                <%= currencyFormat.format(service.getEstimatedCost()) %> (est.)
                            <% } else { %>
                                Cost Pending
                            <% } %>
                        </div>
                        
                        <div class="service-actions">
                            <a href="${pageContext.request.contextPath}/services?action=details&id=<%= service.getId() %>" class="btn btn-primary btn-sm">
                                <i class="fas fa-eye"></i> View Details
                            </a>
                            <% if ("pending".equals(status)) { %>
                                <button class="btn btn-danger btn-sm" onclick="cancelService(<%= service.getId() %>)">
                                    <i class="fas fa-times"></i> Cancel
                                </button>
                            <% } %>
                        </div>
                    </div>
                <% } 
                } %>
            </div>
            
            <!-- Upcoming Services Section -->
            <div class="upcoming-services">
                <div class="upcoming-header">
                    <h2>Upcoming Appointments</h2>
                    <a href="${pageContext.request.contextPath}/services?action=history" class="btn btn-secondary btn-sm">
                        View All
                    </a>
                </div>
                
                <% 
                    // Simulating upcoming services
                    List<ServiceRequest> upcomingServices = activeServices.stream()
                        .filter(s -> "pending".equals(s.getStatus()))
                        .sorted((a, b) -> a.getCreatedAt().compareTo(b.getCreatedAt()))
                        .limit(3)
                        .collect(java.util.stream.Collectors.toList());
                %>
                
                <% if (upcomingServices.isEmpty()) { %>
                    <div style="text-align: center; padding: 2rem; color: var(--text-muted);">
                        <i class="far fa-calendar-check" style="font-size: 2rem; margin-bottom: 1rem; opacity: 0.5;"></i>
                        <p>No upcoming appointments</p>
                    </div>
                <% } else { 
                    for (ServiceRequest upcoming : upcomingServices) { %>
                    <div class="upcoming-item">
                        <div class="upcoming-info">
                            <h4><%= upcoming.getServiceType() != null ? upcoming.getServiceType() : "Service" %></h4>
                            <p><%= upcoming.getBrand() != null ? upcoming.getBrand() : "Vehicle" %> • 
                               <%= upcoming.getVehicleNumber() != null ? upcoming.getVehicleNumber() : "" %></p>
                        </div>
                        <div class="upcoming-date">
                            <i class="far fa-calendar"></i>
                            <%= upcoming.getCreatedAt() != null ? 
                                new java.text.SimpleDateFormat("MMM dd").format(upcoming.getCreatedAt()) : "TBD" %>
                        </div>
                    </div>
                <% } 
                } %>
            </div>
        </main>
    </div>

    <script>
        // Filter services by status
        function filterServices(status) {
            const cards = document.querySelectorAll('.service-card');
            const tabs = document.querySelectorAll('.service-tab');
            
            // Update active tab
            tabs.forEach(tab => tab.classList.remove('active'));
            event.target.classList.add('active');
            
            cards.forEach(card => {
                if (status === 'active') {
                    const cardStatus = card.dataset.status;
                    card.style.display = cardStatus !== 'completed' ? 'block' : 'none';
                } else {
                    card.style.display = card.dataset.status === status ? 'block' : 'none';
                }
            });
            
            // Show empty state if no cards visible
            const visibleCards = Array.from(cards).filter(card => 
                card.style.display !== 'none'
            ).length;
            
            const emptyState = document.querySelector('.empty-state');
            if (emptyState) {
                emptyState.style.display = visibleCards === 0 ? 'block' : 'none';
            }
        }
        
        // Cancel service function
        function cancelService(serviceId) {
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
                idInput.value = serviceId;
                form.appendChild(idInput);
                
                document.body.appendChild(form);
                form.submit();
            }
        }
        
        // Animate progress bars
        document.addEventListener('DOMContentLoaded', function() {
            const progressBars = document.querySelectorAll('.progress-fill');
            progressBars.forEach(bar => {
                const width = bar.style.width;
                bar.style.width = '0';
                setTimeout(() => {
                    bar.style.width = width;
                }, 100);
            });
        });
        
        // Auto-refresh every 30 seconds for live updates
        setInterval(() => {
            // In a real app, you would fetch updates from server
            console.log('Checking for updates...');
        }, 30000);
    </script>
</body>
</html>