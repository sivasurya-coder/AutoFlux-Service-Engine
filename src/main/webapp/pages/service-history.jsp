<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*, java.text.DecimalFormat, java.text.SimpleDateFormat" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
        return;
    }
    
    List<ServiceRequest> serviceRequests = (List<ServiceRequest>) request.getAttribute("serviceRequests");
    if (serviceRequests == null) serviceRequests = new ArrayList<>();
    
    SimpleDateFormat dateFormat = new SimpleDateFormat("MMM dd, yyyy");
    DecimalFormat currencyFormat = new DecimalFormat("$#,##0.00");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Service History - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/customer-dashboard.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }
        
        .filters {
            display: flex;
            gap: 1rem;
            margin-bottom: 2rem;
            flex-wrap: wrap;
        }
        
        .filter-group {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        
        .filter-group label {
            font-weight: 500;
            color: var(--text-secondary);
        }
        
        .filter-group select {
            padding: 0.5rem 1rem;
            border: 1px solid var(--border);
            border-radius: 6px;
            background: var(--surface);
            color: var(--text-primary);
        }
        
        .services-table {
            width: 100%;
            background: var(--surface);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: var(--shadow);
        }
        
        .table-header {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr 1fr auto;
            padding: 1rem 1.5rem;
            background: var(--background);
            border-bottom: 1px solid var(--border);
            font-weight: 600;
            color: var(--text-secondary);
        }
        
        .table-row {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr 1fr auto;
            padding: 1rem 1.5rem;
            border-bottom: 1px solid var(--border);
            align-items: center;
            transition: all 0.3s ease;
        }
        
        .table-row:last-child {
            border-bottom: none;
        }
        
        .table-row:hover {
            background: var(--background);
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
        
        .status-cancelled {
            background: #fee2e2;
            color: #991b1b;
        }
        
        .empty-state {
            text-align: center;
            padding: 3rem 2rem;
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
        
        .view-btn {
            padding: 0.25rem 0.75rem;
            background: var(--primary-color);
            color: white;
            border: none;
            border-radius: 4px;
            font-size: 0.75rem;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.25rem;
        }
        
        .view-btn:hover {
            background: var(--primary-dark);
            text-decoration: none;
        }
        
        .pagination {
            display: flex;
            justify-content: center;
            gap: 0.5rem;
            margin-top: 2rem;
        }
        
        .page-btn {
            padding: 0.5rem 1rem;
            border: 1px solid var(--border);
            border-radius: 6px;
            background: var(--surface);
            color: var(--text-primary);
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .page-btn:hover {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }
        
        .page-btn.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }
        
        .export-btn {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.5rem 1rem;
            background: var(--success);
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .export-btn:hover {
            background: #0da271;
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
                <a href="${pageContext.request.contextPath}/services" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-tools"></i>
                    </div>
                    <span class="nav-text">Services</span>
                </a>
                <a href="${pageContext.request.contextPath}/services?action=history" class="nav-item active">
                    <div class="nav-icon">
                        <i class="fas fa-history"></i>
                    </div>
                    <span class="nav-text">History</span>
                </a>
            </nav>
        </aside>

        <main class="main-content">
            <div class="page-header">
                <h1>Service History</h1>
                <div>
                    <button class="export-btn" onclick="exportToPDF()">
                        <i class="fas fa-file-pdf"></i> Export PDF
                    </button>
                    <a href="${pageContext.request.contextPath}/services?action=new" class="btn btn-primary">
                        <i class="fas fa-plus"></i> New Service
                    </a>
                </div>
            </div>
            
            <!-- Filters -->
            <div class="filters">
                <div class="filter-group">
                    <label for="statusFilter">Status:</label>
                    <select id="statusFilter" onchange="filterServices()">
                        <option value="all">All Status</option>
                        <option value="pending">Pending</option>
                        <option value="in_progress">In Progress</option>
                        <option value="completed">Completed</option>
                        <option value="cancelled">Cancelled</option>
                    </select>
                </div>
                
                <div class="filter-group">
                    <label for="dateFilter">Date:</label>
                    <select id="dateFilter" onchange="filterServices()">
                        <option value="all">All Time</option>
                        <option value="today">Today</option>
                        <option value="week">This Week</option>
                        <option value="month">This Month</option>
                        <option value="year">This Year</option>
                    </select>
                </div>
                
                <div class="filter-group">
                    <label for="vehicleFilter">Vehicle:</label>
                    <select id="vehicleFilter" onchange="filterServices()">
                        <option value="all">All Vehicles</option>
                        <!-- Vehicle options would be populated dynamically -->
                    </select>
                </div>
                
                <div class="filter-group">
                    <label for="sortBy">Sort By:</label>
                    <select id="sortBy" onchange="filterServices()">
                        <option value="date_desc">Newest First</option>
                        <option value="date_asc">Oldest First</option>
                        <option value="cost_desc">Highest Cost</option>
                        <option value="cost_asc">Lowest Cost</option>
                    </select>
                </div>
            </div>
            
            <!-- Services Table -->
            <div class="services-table">
                <div class="table-header">
                    <div>Service Details</div>
                    <div>Vehicle</div>
                    <div>Date</div>
                    <div>Status</div>
                    <div>Cost</div>
                    <div>Actions</div>
                </div>
                
                <% if (serviceRequests.isEmpty()) { %>
                    <div class="empty-state" style="grid-column: 1 / -1; padding: 3rem;">
                        <i class="fas fa-tools"></i>
                        <h3>No Service History</h3>
                        <p>You haven't booked any services yet</p>
                        <a href="${pageContext.request.contextPath}/services?action=new" class="btn btn-primary">
                            <i class="fas fa-plus"></i> Book Your First Service
                        </a>
                    </div>
                <% } else { 
                    for (ServiceRequest service : serviceRequests) { 
                        String status = service.getStatus();
                        String statusClass = "status-" + status;
                %>
                    <div class="table-row" data-status="<%= status %>" 
                         data-date="<%= service.getCreatedAt() != null ? service.getCreatedAt().getTime() : 0 %>"
                         data-cost="<%= service.getActualCost() != null ? service.getActualCost() : service.getEstimatedCost() != null ? service.getEstimatedCost() : 0 %>">
                        <div>
                            <strong><%= service.getServiceType() != null ? service.getServiceType() : "General Service" %></strong>
                            <p style="font-size: 0.875rem; color: var(--text-muted); margin-top: 0.25rem;">
                                <%= service.getProblemDescription() != null && service.getProblemDescription().length() > 50 ? 
                                    service.getProblemDescription().substring(0, 50) + "..." : 
                                    service.getProblemDescription() != null ? service.getProblemDescription() : "No description" %>
                            </p>
                        </div>
                        <div>
                            <%= service.getBrand() != null ? service.getBrand() : "N/A" %>
                            <p style="font-size: 0.875rem; color: var(--text-muted); margin-top: 0.25rem;">
                                <%= service.getVehicleNumber() != null ? service.getVehicleNumber() : "" %>
                            </p>
                        </div>
                        <div>
                            <%= service.getCreatedAt() != null ? dateFormat.format(service.getCreatedAt()) : "N/A" %>
                        </div>
                        <div>
                            <span class="status-badge <%= statusClass %>">
                                <i class="fas fa-circle" style="font-size: 0.5rem;"></i>
                                <%= status.replace("_", " ") %>
                            </span>
                        </div>
                        <div>
                            <% if(service.getActualCost() != null && service.getActualCost() > 0) { %>
                                <strong><%= currencyFormat.format(service.getActualCost()) %></strong>
                            <% } else if(service.getEstimatedCost() != null && service.getEstimatedCost() > 0) { %>
                                <%= currencyFormat.format(service.getEstimatedCost()) %>
                                <span style="font-size: 0.75rem; color: var(--text-muted);">(est.)</span>
                            <% } else { %>
                                <span style="color: var(--text-muted);">Pending</span>
                            <% } %>
                        </div>
                        <div>
                            <a href="${pageContext.request.contextPath}/services?action=details&id=<%= service.getId() %>" class="view-btn">
                                <i class="fas fa-eye"></i> View
                            </a>
                        </div>
                    </div>
                <% } 
                } %>
            </div>
            
            <!-- Pagination -->
            <% if (!serviceRequests.isEmpty()) { %>
            <div class="pagination">
                <button class="page-btn" onclick="changePage(1)">1</button>
                <button class="page-btn" onclick="changePage(2)">2</button>
                <button class="page-btn active" onclick="changePage(3)">3</button>
                <span style="align-self: center; color: var(--text-muted);">...</span>
                <button class="page-btn" onclick="changePage(10)">10</button>
            </div>
            <% } %>
            
            <!-- Stats Summary -->
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; margin-top: 2rem;">
                <div style="background: var(--surface); padding: 1rem; border-radius: 8px; text-align: center;">
                    <div style="font-size: 2rem; font-weight: 700; color: var(--primary-color);">
                        <%= serviceRequests.size() %>
                    </div>
                    <div style="color: var(--text-secondary); font-size: 0.875rem;">Total Services</div>
                </div>
                
                <div style="background: var(--surface); padding: 1rem; border-radius: 8px; text-align: center;">
                    <div style="font-size: 2rem; font-weight: 700; color: var(--success);">
                        <%= serviceRequests.stream().filter(s -> "completed".equals(s.getStatus())).count() %>
                    </div>
                    <div style="color: var(--text-secondary); font-size: 0.875rem;">Completed</div>
                </div>
                
                <div style="background: var(--surface); padding: 1rem; border-radius: 8px; text-align: center;">
                    <%
                        double totalSpent = serviceRequests.stream()
                            .filter(s -> "completed".equals(s.getStatus()))
                            .mapToDouble(s -> s.getActualCost() != null ? s.getActualCost() : 0)
                            .sum();
                    %>
                    <div style="font-size: 2rem; font-weight: 700; color: var(--warning);">
                        <%= currencyFormat.format(totalSpent) %>
                    </div>
                    <div style="color: var(--text-secondary); font-size: 0.875rem;">Total Spent</div>
                </div>
            </div>
        </main>
    </div>

    <script>
        // Filter services
        function filterServices() {
            const statusFilter = document.getElementById('statusFilter').value;
            const dateFilter = document.getElementById('dateFilter').value;
            const sortBy = document.getElementById('sortBy').value;
            
            const rows = document.querySelectorAll('.table-row');
            let visibleCount = 0;
            
            rows.forEach(row => {
                let showRow = true;
                
                // Status filter
                if (statusFilter !== 'all' && row.dataset.status !== statusFilter) {
                    showRow = false;
                }
                
                // Date filter
                if (showRow && dateFilter !== 'all') {
                    const serviceDate = new Date(parseInt(row.dataset.date));
                    const now = new Date();
                    
                    switch(dateFilter) {
                        case 'today':
                            if (serviceDate.toDateString() !== now.toDateString()) showRow = false;
                            break;
                        case 'week':
                            const weekAgo = new Date(now.getTime() - 7 * 24 * 60 * 60 * 1000);
                            if (serviceDate < weekAgo) showRow = false;
                            break;
                        case 'month':
                            const monthAgo = new Date(now.getTime() - 30 * 24 * 60 * 60 * 1000);
                            if (serviceDate < monthAgo) showRow = false;
                            break;
                        case 'year':
                            const yearAgo = new Date(now.getTime() - 365 * 24 * 60 * 60 * 1000);
                            if (serviceDate < yearAgo) showRow = false;
                            break;
                    }
                }
                
                // Show/hide row
                row.style.display = showRow ? 'grid' : 'none';
                if (showRow) visibleCount++;
            });
            
            // Show empty state if no rows visible
            const emptyState = document.querySelector('.empty-state');
            if (emptyState) {
                emptyState.style.display = visibleCount === 0 ? 'block' : 'none';
            }
            
            // Sort rows
            sortTable(sortBy);
        }
        
        // Sort table
        function sortTable(sortBy) {
            const container = document.querySelector('.services-table');
            const rows = Array.from(document.querySelectorAll('.table-row'));
            
            rows.sort((a, b) => {
                switch(sortBy) {
                    case 'date_desc':
                        return parseInt(b.dataset.date) - parseInt(a.dataset.date);
                    case 'date_asc':
                        return parseInt(a.dataset.date) - parseInt(b.dataset.date);
                    case 'cost_desc':
                        return parseFloat(b.dataset.cost) - parseFloat(a.dataset.cost);
                    case 'cost_asc':
                        return parseFloat(a.dataset.cost) - parseFloat(b.dataset.cost);
                    default:
                        return 0;
                }
            });
            
            // Reorder rows
            rows.forEach(row => {
                container.appendChild(row);
            });
        }
        
        // Pagination
        function changePage(pageNum) {
            const pageBtns = document.querySelectorAll('.page-btn');
            pageBtns.forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');
            
            // In a real app, this would load the page from server
            console.log('Loading page', pageNum);
        }
        
        // Export to PDF
        function exportToPDF() {
            // In a real app, this would generate a PDF
            alert('PDF export feature will be available soon.');
        }
        
        // Initialize filters
        document.addEventListener('DOMContentLoaded', function() {
            // Populate vehicle filter (simulated)
            const vehicleFilter = document.getElementById('vehicleFilter');
            const vehicles = ['Toyota Camry', 'Honda Civic', 'Ford F-150'];
            
            vehicles.forEach(vehicle => {
                const option = document.createElement('option');
                option.value = vehicle.toLowerCase().replace(' ', '_');
                option.textContent = vehicle;
                vehicleFilter.appendChild(option);
            });
        });
    </script>
</body>
</html>