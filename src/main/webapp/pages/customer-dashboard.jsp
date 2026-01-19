<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*, java.text.DecimalFormat" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
        return;
    }
    
    Map<String, Object> dashboardData = (Map<String, Object>) request.getAttribute("dashboardData");
    List<Vehicle> vehicles = (List<Vehicle>) dashboardData.get("vehicles");
    List<ServiceRequest> recentServices = (List<ServiceRequest>) dashboardData.get("recentServices");
    List<ServiceRequest> upcomingServices = (List<ServiceRequest>) dashboardData.get("upcomingServices");
    List<ServiceType> recommendedServices = (List<ServiceType>) dashboardData.get("recommendedServices");
    Map<String, Integer> serviceStats = (Map<String, Integer>) dashboardData.get("serviceStats");
    
    Integer vehiclesCount = (Integer) dashboardData.get("vehiclesCount");
    Integer pendingServices = (Integer) dashboardData.get("pendingServices");
    Integer completedServices = (Integer) dashboardData.get("completedServices");
    Double totalSpent = (Double) dashboardData.get("totalSpent");
    Integer loyaltyPoints = (Integer) dashboardData.get("loyaltyPoints");
    String loyaltyTier = (String) dashboardData.get("loyaltyTier");
    
    DecimalFormat currencyFormat = new DecimalFormat("$#,##0.00");
%>
<!DOCTYPE html>
<html lang="en" data-theme="light">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AutoFlux - Customer Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/customer-dashboard.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/chart.js" rel="stylesheet">
     
</head>
<body>
    <!-- Enhanced Navigation -->
    <nav class="navbar glass">
        <div class="nav-brand">
            <span class="logo-icon">⚡</span>
            <span class="logo-text">AutoFlux</span>
        </div>
        
        <div class="nav-actions">
            <!-- Quick Action Buttons -->
            <div class="quick-action-buttons">
                <button class="btn-action" onclick="showQuickServiceModal()" title="Quick Service">
                    <i class="fas fa-bolt"></i>
                </button>
                <button class="btn-action" onclick="location.href='${pageContext.request.contextPath}/vehicles?action=add'" title="Add Vehicle">
                    <i class="fas fa-plus"></i>
                </button>
            </div>
            
            <!-- Theme Toggle -->
            <button class="theme-toggle glass" id="themeToggle" title="Toggle theme">
                <i class="fas fa-moon"></i>
                <i class="fas fa-sun"></i>
            </button>
            
            <!-- Notifications -->
            <div class="notification-bell">
                <i class="fas fa-bell"></i>
                <span class="notification-count"><%= pendingServices %></span>
            </div>
            
            <!-- Enhanced User Menu -->
            <div class="user-menu glass">
                <div class="user-avatar">
                    <i class="fas fa-user"></i>
                </div>
                <span class="user-name"><%= user.getUsername() %></span>
                <i class="fas fa-chevron-down"></i>
                
                <div class="user-dropdown glass">
                    <div class="user-info">
                        <div class="user-avatar-large">
                            <i class="fas fa-user"></i>
                        </div>
                        <div class="user-details">
                            <strong><%= user.getUsername() %></strong>
                            <span><%= user.getEmail() %></span>
                            <div class="loyalty-badge <%= loyaltyTier.toLowerCase() %>">
                                <i class="fas fa-crown"></i> <%= loyaltyTier %> Member
                            </div>
                        </div>
                    </div>
                    <div class="dropdown-divider"></div>
                    <a href="${pageContext.request.contextPath}/profile" class="dropdown-item">
                        <i class="fas fa-user-cog"></i> Profile Settings
                    </a>
                    <a href="${pageContext.request.contextPath}/vehicles" class="dropdown-item">
                        <i class="fas fa-car"></i> My Vehicles
                    </a>
                    <a href="${pageContext.request.contextPath}/history" class="dropdown-item">
                        <i class="fas fa-history"></i> Service History
                    </a>
                    <div class="dropdown-divider"></div>
                    <a href="${pageContext.request.contextPath}/logout" class="dropdown-item logout">
                        <i class="fas fa-sign-out-alt"></i> Sign Out
                    </a>
                </div>
            </div>
        </div>
    </nav>

    <!-- Enhanced Dashboard Layout -->
    <div class="dashboard-container">
        <!-- Sidebar -->
        <aside class="sidebar glass">
            <nav class="sidebar-nav">
                <a href="#dashboard" class="nav-item active" data-section="dashboard">
                    <div class="nav-icon">
                        <i class="fas fa-home"></i>
                    </div>
                    <span class="nav-text">Dashboard</span>
                </a>
                <a href="${pageContext.request.contextPath}/vehicles" class="nav-item" data-section="vehicles">
                    <div class="nav-icon">
                        <i class="fas fa-car"></i>
                    </div>
                    <span class="nav-text">My Vehicles</span>
                    <% if(vehiclesCount > 0) { %>
                        <span class="nav-badge"><%= vehiclesCount %></span>
                    <% } %>
                </a>
                <a href="${pageContext.request.contextPath}/services" class="nav-item" data-section="services">
                    <div class="nav-icon">
                        <i class="fas fa-tools"></i>
                    </div>
                    <span class="nav-text">Services</span>
                    <% if(pendingServices > 0) { %>
                        <span class="nav-badge warning"><%= pendingServices %></span>
                    <% } %>
                </a>
                <a href="${pageContext.request.contextPath}/history" class="nav-item" data-section="history">
                    <div class="nav-icon">
                        <i class="fas fa-history"></i>
                    </div>
                    <span class="nav-text">History</span>
                </a>
                <a href="${pageContext.request.contextPath}/invoices" class="nav-item" data-section="invoices">
                    <div class="nav-icon">
                        <i class="fas fa-file-invoice-dollar"></i>
                    </div>
                    <span class="nav-text">Invoices</span>
                </a>
                <a href="${pageContext.request.contextPath}/rewards" class="nav-item" data-section="rewards">
                    <div class="nav-icon">
                        <i class="fas fa-gift"></i>
                    </div>
                    <span class="nav-text">Rewards</span>
                    <span class="nav-badge success"><%= loyaltyPoints %></span>
                </a>
            </nav>
            
            <!-- Sidebar Footer -->
            <div class="sidebar-footer">
                <div class="support-card">
                    <div class="support-icon">
                        <i class="fas fa-headset"></i>
                    </div>
                    <div class="support-info">
                        <strong>Need Help?</strong>
                        <span>24/7 Support</span>
                    </div>
                    <button class="btn-support" onclick="contactSupport()">
                        <i class="fas fa-phone"></i>
                    </button>
                </div>
            </div>
        </aside>

        <!-- Main Content Area -->
        <main class="main-content">
            <!-- Welcome Section with Personalization -->
            <section class="welcome-section glass">
                <div class="welcome-content">
                    <div class="welcome-text">
                        <h1 class="welcome-title">
                            Good <span id="greetingTime">Morning</span>, <%= user.getUsername() %>! 
                            <span class="welcome-emoji">👋</span>
                        </h1>
                        <p class="welcome-subtitle">
                            <% if(pendingServices > 0) { %>
                                You have <strong><%= pendingServices %> pending services</strong> that need your attention.
                            <% } else { %>
                                Everything looks great! Your vehicles are up to date.
                            <% } %>
                        </p>
                    </div>
                    <div class="loyalty-display">
                        <div class="loyalty-card <%= loyaltyTier.toLowerCase() %>">
                            <div class="loyalty-icon">
                                <i class="fas fa-crown"></i>
                            </div>
                            <div class="loyalty-info">
                                <span class="loyalty-tier"><%= loyaltyTier %> Member</span>
                                <span class="loyalty-points"><%= loyaltyPoints %> Points</span>
                            </div>
                            <div class="progress-bar">
                                <div class="progress-fill" style="width: <%= Math.min((loyaltyPoints / 500.0) * 100, 100) %>%"></div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- Quick Actions Grid -->
                <div class="quick-actions-grid">
                    <button class="quick-action-card primary" onclick="location.href='${pageContext.request.contextPath}/services?action=new'">
                        <div class="action-icon">
                            <i class="fas fa-plus-circle"></i>
                        </div>
                        <span class="action-text">New Service</span>
                    </button>
                    
                    <button class="quick-action-card success" onclick="location.href='${pageContext.request.contextPath}/vehicles?action=add'">
                        <div class="action-icon">
                            <i class="fas fa-car-side"></i>
                        </div>
                        <span class="action-text">Add Vehicle</span>
                    </button>
                    
                    <button class="quick-action-card warning" onclick="showEmergencyModal()">
                        <div class="action-icon">
                            <i class="fas fa-ambulance"></i>
                        </div>
                        <span class="action-text">Emergency</span>
                    </button>
                    
                    <button class="quick-action-card info" onclick="location.href='${pageContext.request.contextPath}/rewards'">
                        <div class="action-icon">
                            <i class="fas fa-gift"></i>
                        </div>
                        <span class="action-text">Rewards</span>
                    </button>
                </div>
            </section>

            <!-- Enhanced Stats Grid with Animations -->
            <section class="stats-grid">
                <div class="stat-card glass" data-aos="fade-up">
                    <div class="stat-header">
                        <div class="stat-icon vehicles">
                            <i class="fas fa-car"></i>
                        </div>
                        <div class="stat-trend up">
                            <i class="fas fa-arrow-up"></i> 12%
                        </div>
                    </div>
                    <div class="stat-content">
                        <h3 class="stat-value"><%= vehiclesCount %></h3>
                        <p class="stat-label">Registered Vehicles</p>
                        <div class="stat-progress">
                            <div class="progress-bar">
                                <div class="progress-fill" style="width: <%= Math.min((vehiclesCount / 5.0) * 100, 100) %>%"></div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="stat-card glass" data-aos="fade-up" data-aos-delay="100">
                    <div class="stat-header">
                        <div class="stat-icon pending">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div class="stat-trend down">
                            <i class="fas fa-arrow-down"></i> 5%
                        </div>
                    </div>
                    <div class="stat-content">
                        <h3 class="stat-value"><%= pendingServices %></h3>
                        <p class="stat-label">Pending Services</p>
                        <div class="stat-progress">
                            <div class="progress-bar">
                                <div class="progress-fill warning" style="width: <%= Math.min((pendingServices / 10.0) * 100, 100) %>%"></div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="stat-card glass" data-aos="fade-up" data-aos-delay="200">
                    <div class="stat-header">
                        <div class="stat-icon completed">
                            <i class="fas fa-check-circle"></i>
                        </div>
                        <div class="stat-trend up">
                            <i class="fas fa-arrow-up"></i> 18%
                        </div>
                    </div>
                    <div class="stat-content">
                        <h3 class="stat-value"><%= completedServices %></h3>
                        <p class="stat-label">Completed Services</p>
                        <div class="stat-progress">
                            <div class="progress-bar">
                                <div class="progress-fill success" style="width: <%= Math.min((completedServices / 50.0) * 100, 100) %>%"></div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="stat-card glass" data-aos="fade-up" data-aos-delay="300">
                    <div class="stat-header">
                        <div class="stat-icon revenue">
                            <i class="fas fa-dollar-sign"></i>
                        </div>
                        <div class="stat-trend up">
                            <i class="fas fa-arrow-up"></i> 22%
                        </div>
                    </div>
                    <div class="stat-content">
                        <h3 class="stat-value"><%= totalSpent != null ? currencyFormat.format(totalSpent) : "$0.00" %></h3>
                        <p class="stat-label">Total Spent</p>
                        <div class="stat-progress">
                            <div class="progress-bar">
                                <div class="progress-fill info" style="width: 65%"></div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Main Content Grid -->
            <div class="content-grid">
                <!-- Left Column -->
                <div class="content-column">
                    <!-- Service Progress Section -->
                    <section class="service-progress-section glass" data-aos="fade-right">
                        <div class="section-header">
                            <h2>Service Progress</h2>
                            <a href="${pageContext.request.contextPath}/services" class="view-all">View All</a>
                        </div>
                        <div class="progress-timeline">
                            <% if(recentServices.isEmpty()) { %>
                                <div class="empty-state">
                                    <i class="fas fa-tasks"></i>
                                    <h3>No Active Services</h3>
                                    <p>Start by booking a new service</p>
                                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/services?action=new'">
                                        Book Service
                                    </button>
                                </div>
                            <% } else { 
                                for(ServiceRequest service : recentServices) { %>
                                <div class="timeline-item">
                                    <div class="timeline-marker <%= service.getStatus() %>">
                                        <i class="fas fa-<%= getStatusIcon(service.getStatus()) %>"></i>
                                    </div>
                                    <div class="timeline-content">
                                        <div class="timeline-header">
                                            <h4><%= service.getServiceType() %></h4>
                                            <span class="timeline-time"><%= formatDate(service.getCreatedAt()) %></span>
                                        </div>
                                        <p class="timeline-description">
                                            Vehicle: <%= getVehicleName(service.getVehicleId(), vehicles) %>
                                        </p>
                                        <div class="progress-container">
                                            <div class="progress-bar">
                                                <div class="progress-fill <%= service.getStatus() %>" 
                                                     style="width: <%= getProgressWidth(service.getStatus()) %>%"></div>
                                            </div>
                                            <span class="progress-text"><%= getStatusText(service.getStatus()) %></span>
                                        </div>
                                    </div>
                                </div>
                            <% } 
                            } %>
                        </div>
                    </section>

                    <!-- Recommended Services -->
                    <section class="recommended-services glass" data-aos="fade-right" data-aos-delay="200">
                        <div class="section-header">
                            <h2>Recommended for You</h2>
                            <span class="ai-badge">AI Powered</span>
                        </div>
                        <div class="recommendations-grid">
                            <% if(recommendedServices.isEmpty()) { %>
                                <div class="empty-state">
                                    <i class="fas fa-robot"></i>
                                    <p>No recommendations available</p>
                                </div>
                            <% } else { 
                                for(ServiceType service : recommendedServices) { %>
                                <div class="recommendation-card">
                                    <div class="service-icon">
                                        <i class="fas fa-wrench"></i>
                                    </div>
                                    <div class="service-info">
                                        <h4><%= service.getName() %></h4>
                                        <p class="service-duration">
                                            <i class="fas fa-clock"></i> <%= service.getDurationMinutes() %> mins
                                        </p>
                                        <p class="service-cost">
                                            <%= currencyFormat.format(service.getCost()) %>
                                        </p>
                                    </div>
                                    <button class="btn-book" onclick="bookService(<%= service.getId() %>)">
                                        Book Now
                                    </button>
                                </div>
                            <% } 
                            } %>
                        </div>
                    </section>
                </div>

                <!-- Right Column -->
                <div class="content-column">
                    <!-- Upcoming Services -->
                    <section class="upcoming-services glass" data-aos="fade-left">
                        <div class="section-header">
                            <h2>Upcoming Services</h2>
                            <a href="${pageContext.request.contextPath}/calendar" class="view-all">Calendar</a>
                        </div>
                        <div class="upcoming-list">
                            <% if(upcomingServices.isEmpty()) { %>
                                <div class="empty-state">
                                    <i class="fas fa-calendar-check"></i>
                                    <p>No upcoming services scheduled</p>
                                </div>
                            <% } else { 
                                for(ServiceRequest service : upcomingServices) { %>
                                <div class="upcoming-item">
                                    <div class="upcoming-date">
                                        <i class="fas fa-clock"></i> 
<% 
    if(service != null && service.getScheduledDate() != null) { 
        out.print(getTime(service.getScheduledDate()));
    } else {
        out.print("Not scheduled");
    }
%>
                                        <p class="upcoming-vehicle">
                                            <%= getVehicleName(service.getVehicleId(), vehicles) %>
                                        </p>
                                    </div>
                                    <div class="upcoming-actions">
                                        <button class="btn-icon" title="Reschedule">
                                            <i class="fas fa-calendar-alt"></i>
                                        </button>
                                        <button class="btn-icon" title="Cancel">
                                            <i class="fas fa-times"></i>
                                        </button>
                                    </div>
                                </div>
                            <% } 
                            } %>
                        </div>
                    </section>
                    

                    <!-- My Vehicles Enhanced -->
                    <section class="my-vehicles-enhanced glass" data-aos="fade-left" data-aos-delay="200">
                        <div class="section-header">
                            <h2>My Vehicles</h2>
                            <a href="${pageContext.request.contextPath}/vehicles" class="view-all">Manage All</a>
                        </div>
                        <div class="vehicles-carousel">
                            <% if(vehicles.isEmpty()) { %>
                                <div class="empty-state">
                                    <i class="fas fa-car"></i>
                                    <h3>No Vehicles Added</h3>
                                    <p>Add your first vehicle to get started</p>
                                    <button class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/vehicles?action=add'">
                                        Add Vehicle
                                    </button>
                                </div>
                            <% } else { 
                                for(Vehicle vehicle : vehicles) { %>
                                <div class="vehicle-card-enhanced">
                                    <div class="vehicle-header">
                                        <div class="vehicle-image">
                                            <i class="fas fa-car-side"></i>
                                        </div>
                                        <div class="vehicle-info">
                                            <h3><%= vehicle.getBrand() %> <%= vehicle.getModel() %></h3>
                                            <p class="vehicle-details">
                                                <%= vehicle.getYear() %> • <%= vehicle.getColor() %> • <%= vehicle.getFuelType() %>
                                            </p>
                                            <p class="vehicle-plate">
                                                <i class="fas fa-tag"></i> <%= vehicle.getVehicleNumber() %>
                                            </p>
                                        </div>
                                    </div>
                                    <div class="vehicle-stats">
                                        <div class="vehicle-stat">
                                            <span class="stat-value">5</span>
                                            <span class="stat-label">Services</span>
                                        </div>
                                        <div class="vehicle-stat">
                                            <span class="stat-value">12K</span>
                                            <span class="stat-label">KM</span>
                                        </div>
                                        <div class="vehicle-stat">
                                            <span class="stat-value">A</span>
                                            <span class="stat-label">Grade</span>
                                        </div>
                                    </div>
                                    <div class="vehicle-actions">
                                        <button class="btn-action primary" 
                                                onclick="location.href='${pageContext.request.contextPath}/services?action=new&vehicleId=<%= vehicle.getId() %>'">
                                            <i class="fas fa-tools"></i> Service
                                        </button>
                                        <button class="btn-action secondary"
                                                onclick="location.href='${pageContext.request.contextPath}/vehicles?action=view&id=<%= vehicle.getId() %>'">
                                            <i class="fas fa-eye"></i> View
                                        </button>
                                    </div>
                                </div>
                            <% } 
                            } %>
                        </div>
                    </section>
                </div>
            </div>
        </main>
    </div>

    <!-- JavaScript -->
    <script src="${pageContext.request.contextPath}/js/customer-dashboard.js"></script>
    <script src="${pageContext.request.contextPath}/js/theme-toggle.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.js"></script> 
    <script>
        // Initialize animations
        AOS.init({
            duration: 800,
            once: true
        });
        
        // Update greeting based on time of day
        function updateGreeting() {
            const hour = new Date().getHours();
            const greeting = hour < 12 ? 'Morning' : hour < 18 ? 'Afternoon' : 'Evening';
            document.getElementById('greetingTime').textContent = greeting;
        }
        updateGreeting();
    </script>
</body>
</html>

<%!
    // Helper methods for JSP
    private String getStatusIcon(String status) {
        switch(status.toLowerCase()) {
            case "pending": return "clock";
            case "in_progress": return "sync";
            case "completed": return "check-circle";
            case "cancelled": return "times-circle";
            default: return "question-circle";
        }
    }
    
    private String getProgressWidth(String status) {
        switch(status.toLowerCase()) {
            case "pending": return "25";
            case "in_progress": return "65";
            case "completed": return "100";
            case "cancelled": return "100";
            default: return "0";
        }
    }
    
    private String getStatusText(String status) {
        switch(status.toLowerCase()) {
            case "pending": return "Awaiting confirmation";
            case "in_progress": return "In progress";
            case "completed": return "Completed";
            case "cancelled": return "Cancelled";
            default: return status;
        }
    }
    
    private String getVehicleName(int vehicleId, List<Vehicle> vehicles) {
        return vehicles.stream()
                      .filter(v -> v.getId() == vehicleId)
                      .findFirst()
                      .map(v -> v.getBrand() + " " + v.getModel())
                      .orElse("Unknown Vehicle");
    }
    
    private String formatDate(Date date) {
        if (date == null) return "Recently";
        // Simple date formatting - you might want to use SimpleDateFormat
        return "2 days ago"; // Placeholder
    }
    
    private String getDayOfMonth(Date date) {
        if (date == null) return "??";
        // Extract day from date
        return "15"; // Placeholder
    }
    
    private String getMonthAbbr(Date date) {
        if (date == null) return "???";
        return "NOV"; // Placeholder
    }
    
    private String getTime(Date date) {
        if (date == null) return "??:??";
        return "10:00 AM"; // Placeholder
    }
%>
