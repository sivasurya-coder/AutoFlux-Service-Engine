<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
        return;
    }
    
    Vehicle vehicle = (Vehicle) request.getAttribute("vehicle");
    if (vehicle == null) {
        response.sendRedirect("vehicles?error=Vehicle not found");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Vehicle - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/customer-dashboard.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .form-container {
            max-width: 600px;
            margin: 0 auto;
        }
        
        .form-section {
            background: var(--surface);
            padding: 2rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
            margin-bottom: 2rem;
        }
        
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--text-primary);
        }
        
        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 0.75rem 1rem;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 1rem;
            background: var(--background);
            color: var(--text-primary);
            transition: border-color 0.3s ease;
        }
        
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.1);
        }
        
        .form-actions {
            display: flex;
            gap: 1rem;
            justify-content: flex-end;
            margin-top: 2rem;
        }
        
        .vehicle-image {
            text-align: center;
            margin-bottom: 2rem;
        }
        
        .vehicle-image i {
            font-size: 4rem;
            color: var(--primary-color);
            margin-bottom: 1rem;
        }
        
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
        
        .alert-error {
            background: #fee2e2;
            color: #991b1b;
            border: 1px solid #fecaca;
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
                        <i class="fas fa-arrow-left"></i>
                    </div>
                    <span class="nav-text">Back to Dashboard</span>
                </a>
                <a href="${pageContext.request.contextPath}/vehicles" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-car"></i>
                    </div>
                    <span class="nav-text">My Vehicles</span>
                </a>
            </nav>
        </aside>

        <main class="main-content">
            <div class="page-header">
                <h1>Edit Vehicle</h1>
                <button class="btn btn-secondary" onclick="history.back()">
                    <i class="fas fa-times"></i> Cancel
                </button>
            </div>
            
            <% String error = request.getParameter("error"); %>
            <% if (error != null) { %>
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i> <%= error %>
                </div>
            <% } %>
            
            <div class="form-container">
                <div class="vehicle-image">
                    <i class="fas fa-car"></i>
                    <h3><%= vehicle.getBrand() %> <%= vehicle.getModel() %></h3>
                </div>
                
                <form action="${pageContext.request.contextPath}/vehicles" method="post" class="vehicle-form">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" name="id" value="<%= vehicle.getId() %>">
                    
                    <div class="form-section">
                        <h2 style="margin-bottom: 1.5rem; color: var(--text-primary);">Vehicle Information</h2>
                        
                        <div class="form-group">
                            <label for="vehicleType">Vehicle Type</label>
                            <select id="vehicleType" name="vehicleType">
                                <option value="Sedan" <%= "Sedan".equals(vehicle.getVehicleType()) ? "selected" : "" %>>Sedan</option>
                                <option value="SUV" <%= "SUV".equals(vehicle.getVehicleType()) ? "selected" : "" %>>SUV</option>
                                <option value="Hatchback" <%= "Hatchback".equals(vehicle.getVehicleType()) ? "selected" : "" %>>Hatchback</option>
                                <option value="Coupe" <%= "Coupe".equals(vehicle.getVehicleType()) ? "selected" : "" %>>Coupe</option>
                                <option value="Convertible" <%= "Convertible".equals(vehicle.getVehicleType()) ? "selected" : "" %>>Convertible</option>
                                <option value="Minivan" <%= "Minivan".equals(vehicle.getVehicleType()) ? "selected" : "" %>>Minivan</option>
                                <option value="Pickup Truck" <%= "Pickup Truck".equals(vehicle.getVehicleType()) ? "selected" : "" %>>Pickup Truck</option>
                                <option value="Motorcycle" <%= "Motorcycle".equals(vehicle.getVehicleType()) ? "selected" : "" %>>Motorcycle</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="brand">Brand</label>
                            <input type="text" id="brand" name="brand" value="<%= vehicle.getBrand() != null ? vehicle.getBrand() : "" %>" 
                                   placeholder="Enter vehicle brand" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="model">Model</label>
                            <input type="text" id="model" name="model" value="<%= vehicle.getModel() != null ? vehicle.getModel() : "" %>" 
                                   placeholder="Enter vehicle model" required>
                        </div>
                        
                        <div class="form-row" style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                            <div class="form-group">
                                <label for="year">Year</label>
                                <select id="year" name="year" required>
                                    <option value="">Select Year</option>
                                    <% for(int y = 2025; y >= 1990; y--) { 
                                        String selected = (vehicle.getYear() == y) ? "selected" : "";
                                    %>
                                        <option value="<%= y %>" <%= selected %>><%= y %></option>
                                    <% } %>
                                </select>
                            </div>
                            
                            <div class="form-group">
                                <label for="color">Color</label>
                                <select id="color" name="color">
                                    <option value="">Select Color</option>
                                    <%
                                        String[] colors = {"White", "Black", "Silver", "Gray", "Red", "Blue", "Green", "Yellow", "Orange", "Brown"};
                                        for(String color : colors) {
                                            String selected = color.equals(vehicle.getColor()) ? "selected" : "";
                                    %>
                                        <option value="<%= color %>" <%= selected %>><%= color %></option>
                                    <% } %>
                                </select>
                            </div>
                        </div>
                        
                        <div class="form-row" style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                            <div class="form-group">
                                <label for="fuelType">Fuel Type</label>
                                <select id="fuelType" name="fuelType">
                                    <option value="">Select Fuel Type</option>
                                    <%
                                        String[] fuelTypes = {"Petrol", "Diesel", "Electric", "Hybrid", "CNG", "LPG"};
                                        for(String fuel : fuelTypes) {
                                            String selected = fuel.equals(vehicle.getFuelType()) ? "selected" : "";
                                    %>
                                        <option value="<%= fuel %>" <%= selected %>><%= fuel %></option>
                                    <% } %>
                                </select>
                            </div>
                            
                            <div class="form-group">
                                <label for="vehicleNumber">Vehicle Number</label>
                                <input type="text" id="vehicleNumber" name="vehicleNumber" 
                                       value="<%= vehicle.getVehicleNumber() != null ? vehicle.getVehicleNumber() : "" %>"
                                       placeholder="e.g., ABC-1234" required>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="additionalInfo">Additional Information</label>
                            <textarea id="additionalInfo" name="additionalInfo" rows="3"
                                      placeholder="Any additional details about your vehicle..."></textarea>
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-danger" onclick="deleteVehicle(<%= vehicle.getId() %>)">
                            <i class="fas fa-trash"></i> Delete Vehicle
                        </button>
                        <button type="button" class="btn btn-secondary" onclick="history.back()">
                            Cancel
                        </button>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i> Save Changes
                        </button>
                    </div>
                </form>
            </div>
        </main>
    </div>

    <script>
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
        
        // Form validation
        document.querySelector('.vehicle-form').addEventListener('submit', function(e) {
            const year = document.getElementById('year').value;
            const currentYear = new Date().getFullYear();
            
            if (year && (year < 1990 || year > currentYear + 1)) {
                e.preventDefault();
                alert('Please enter a valid year between 1990 and ' + (currentYear + 1));
                return false;
            }
            
            const vehicleNumber = document.getElementById('vehicleNumber').value;
            if (vehicleNumber && !/^[A-Za-z0-9- ]{3,10}$/.test(vehicleNumber)) {
                e.preventDefault();
                alert('Please enter a valid vehicle number (e.g., ABC-1234)');
                return false;
            }
            
            // Show loading state
            const submitBtn = this.querySelector('button[type="submit"]');
            const originalText = submitBtn.innerHTML;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving Changes...';
            submitBtn.disabled = true;
            
            setTimeout(() => {
                submitBtn.innerHTML = originalText;
                submitBtn.disabled = false;
            }, 2000);
        });
    </script>
</body>
</html>