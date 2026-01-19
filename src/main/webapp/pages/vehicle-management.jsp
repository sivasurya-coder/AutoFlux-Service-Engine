<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
        return;
    }
    
    List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
    if (vehicles == null) vehicles = new ArrayList<>();
    
    String success = request.getParameter("success");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Vehicles - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/customer-dashboard.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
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
        
        .vehicles-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
        }
        
        .vehicle-card {
            background: var(--surface);
            border-radius: 12px;
            padding: 1.5rem;
            box-shadow: var(--shadow);
            transition: all 0.3s ease;
            cursor: pointer;
            border: 1px solid transparent;
        }
        
        .vehicle-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-lg);
            border-color: var(--primary-color);
        }
        
        .vehicle-header {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1rem;
        }
        
        .vehicle-icon {
            width: 3rem;
            height: 3rem;
            background: var(--primary-color);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.25rem;
            flex-shrink: 0;
        }
        
        .vehicle-info h3 {
            margin: 0 0 0.25rem 0;
            font-size: 1.1rem;
            color: var(--text-primary);
        }
        
        .vehicle-info p {
            margin: 0 0 0.25rem 0;
            color: var(--text-secondary);
            font-size: 0.875rem;
        }
        
        .vehicle-plate {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: var(--primary-color);
            font-weight: 600;
            font-size: 0.875rem;
            margin-top: 0.5rem;
        }
        
        .vehicle-actions {
            display: flex;
            gap: 0.5rem;
            margin-top: 1.5rem;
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
                <a href="${pageContext.request.contextPath}/vehicles" class="nav-item active">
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
                <a href="${pageContext.request.contextPath}/profile" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-user"></i>
                    </div>
                    <span class="nav-text">Profile</span>
                </a>
            </nav>
        </aside>

        <main class="main-content">
            <div class="page-header">
                <h1>My Vehicles</h1>
                <a href="${pageContext.request.contextPath}/vehicles?action=add" class="btn btn-primary">
                    <i class="fas fa-plus"></i> Add Vehicle
                </a>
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
            
            <div class="vehicles-grid">
                <% if (vehicles.isEmpty()) { %>
                    <div class="empty-state">
                        <i class="fas fa-car"></i>
                        <h3>No Vehicles Added</h3>
                        <p>Add your first vehicle to get started with services</p>
                        <a href="${pageContext.request.contextPath}/vehicles?action=add" class="btn btn-primary">
                            <i class="fas fa-plus"></i> Add Your First Vehicle
                        </a>
                    </div>
                <% } else { 
                    for (Vehicle vehicle : vehicles) { %>
                    <div class="vehicle-card" data-vehicle-id="<%= vehicle.getId() %>">
                        <div class="vehicle-header">
                            <div class="vehicle-icon">
                                <i class="fas fa-car-side"></i>
                            </div>
                            <div class="vehicle-info">
                                <h3><%= vehicle.getBrand() %> <%= vehicle.getModel() %></h3>
                                <p><%= vehicle.getYear() %> • <%= vehicle.getColor() != null ? vehicle.getColor() : "N/A" %></p>
                                <p><%= vehicle.getVehicleType() != null ? vehicle.getVehicleType() : "Sedan" %> • <%= vehicle.getFuelType() != null ? vehicle.getFuelType() : "Petrol" %></p>
                                <div class="vehicle-plate">
                                    <i class="fas fa-tag"></i> 
                                    <%= vehicle.getVehicleNumber() != null ? vehicle.getVehicleNumber() : "No Plate" %>
                                </div>
                            </div>
                        </div>
                        <div class="vehicle-actions">
                            <a href="${pageContext.request.contextPath}/services?action=new&vehicleId=<%= vehicle.getId() %>" class="btn-sm">
                                <i class="fas fa-tools"></i> Book Service
                            </a>
                            <a href="${pageContext.request.contextPath}/vehicles?action=edit&id=<%= vehicle.getId() %>" class="btn-sm btn-secondary">
                                <i class="fas fa-edit"></i> Edit
                            </a>
                            <button class="btn-sm btn-danger" onclick="deleteVehicle(<%= vehicle.getId() %>)">
                                <i class="fas fa-trash"></i> Delete
                            </button>
                        </div>
                    </div>
                <% } 
                } %>
            </div>
        </main>
    </div>

    <script>
        // Make vehicle cards clickable (goes to edit page)
        document.querySelectorAll('.vehicle-card').forEach(card => {
            card.addEventListener('click', function(e) {
                // Don't trigger if clicking on buttons
                if (!e.target.closest('.vehicle-actions')) {
                    const vehicleId = this.getAttribute('data-vehicle-id');
                    window.location.href = '${pageContext.request.contextPath}/vehicles?action=edit&id=' + vehicleId;
                }
            });
        });
        
        function deleteVehicle(vehicleId) {
            if (confirm('Are you sure you want to delete this vehicle? This action cannot be undone.')) {
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = '${pageContext.request.contextPath}/vehicles';
                
                const actionInput = document.createElement('input');
                actionInput.type = 'hidden';
                actionInput.name = 'action';
                actionInput.value = 'delete';
                form.appendChild(actionInput);
                
                const idInput = document.createElement('input');
                idInput.type = 'hidden';
                idInput.name = 'id';
                idInput.value = vehicleId;
                form.appendChild(idInput);
                
                document.body.appendChild(form);
                form.submit();
            }
        }
        
        // Add hover effects
        const vehicleCards = document.querySelectorAll('.vehicle-card');
        vehicleCards.forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-5px)';
                this.style.boxShadow = 'var(--shadow-lg)';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
                this.style.boxShadow = 'var(--shadow)';
            });
        });
    </script>
</body>
</html>