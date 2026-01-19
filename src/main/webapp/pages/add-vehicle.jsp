<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Vehicle - AutoFlux</title>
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
        
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }
    </style>
</head>
<body>
    <!-- Navigation (same as dashboard) -->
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
        <!-- Sidebar (simplified) -->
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
                <h1>Add New Vehicle</h1>
                <button class="btn btn-secondary" onclick="history.back()">
                    <i class="fas fa-times"></i> Cancel
                </button>
            </div>
            
            <% 
                String success = request.getParameter("success");
                String error = request.getParameter("error");
            %>
            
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
            
            <div class="form-container">
                <form action="${pageContext.request.contextPath}/vehicles" method="post" class="vehicle-form">
                    <input type="hidden" name="action" value="add">
                    
                    <div class="form-section">
                        <h2 style="margin-bottom: 1.5rem; color: var(--text-primary);">Vehicle Information</h2>
                        
                        <div class="form-group">
                            <label for="vehicleType">Vehicle Type *</label>
                            <select id="vehicleType" name="vehicleType" required>
                                <option value="">Select Vehicle Type</option>
                                <option value="Sedan">Sedan</option>
                                <option value="SUV">SUV</option>
                                <option value="Hatchback">Hatchback</option>
                                <option value="Coupe">Coupe</option>
                                <option value="Convertible">Convertible</option>
                                <option value="Minivan">Minivan</option>
                                <option value="Pickup Truck">Pickup Truck</option>
                                <option value="Motorcycle">Motorcycle</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="brand">Brand *</label>
                            <select id="brand" name="brand" required onchange="updateModels()">
                                <option value="">Select Brand</option>
                                <option value="Toyota">Toyota</option>
                                <option value="Honda">Honda</option>
                                <option value="Ford">Ford</option>
                                <option value="Chevrolet">Chevrolet</option>
                                <option value="BMW">BMW</option>
                                <option value="Mercedes-Benz">Mercedes-Benz</option>
                                <option value="Audi">Audi</option>
                                <option value="Hyundai">Hyundai</option>
                                <option value="Kia">Kia</option>
                                <option value="Nissan">Nissan</option>
                                <option value="Volkswagen">Volkswagen</option>
                                <option value="Tesla">Tesla</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="model">Model *</label>
                            <input type="text" id="model" name="model" required 
                                   placeholder="Enter vehicle model">
                        </div>
                        
                        <div class="form-row" style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                            <div class="form-group">
                                <label for="year">Year *</label>
                                <select id="year" name="year" required>
                                    <option value="">Select Year</option>
                                    <% for(int y = 2025; y >= 1990; y--) { %>
                                        <option value="<%= y %>"><%= y %></option>
                                    <% } %>
                                </select>
                            </div>
                            
                            <div class="form-group">
                                <label for="color">Color</label>
                                <select id="color" name="color">
                                    <option value="">Select Color</option>
                                    <option value="White">White</option>
                                    <option value="Black">Black</option>
                                    <option value="Silver">Silver</option>
                                    <option value="Gray">Gray</option>
                                    <option value="Red">Red</option>
                                    <option value="Blue">Blue</option>
                                    <option value="Green">Green</option>
                                    <option value="Yellow">Yellow</option>
                                    <option value="Orange">Orange</option>
                                    <option value="Brown">Brown</option>
                                </select>
                            </div>
                        </div>
                        
                        <div class="form-row" style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                            <div class="form-group">
                                <label for="fuelType">Fuel Type</label>
                                <select id="fuelType" name="fuelType">
                                    <option value="">Select Fuel Type</option>
                                    <option value="Petrol">Petrol</option>
                                    <option value="Diesel">Diesel</option>
                                    <option value="Electric">Electric</option>
                                    <option value="Hybrid">Hybrid</option>
                                    <option value="CNG">CNG</option>
                                    <option value="LPG">LPG</option>
                                </select>
                            </div>
                            
                            <div class="form-group">
                                <label for="vehicleNumber">Vehicle Number *</label>
                                <input type="text" id="vehicleNumber" name="vehicleNumber" required
                                       placeholder="e.g., ABC-1234">
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="additionalInfo">Additional Information</label>
                            <textarea id="additionalInfo" name="additionalInfo" rows="3"
                                      placeholder="Any additional details about your vehicle..."></textarea>
                        </div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary" onclick="history.back()">
                            Cancel
                        </button>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-plus"></i> Add Vehicle
                        </button>
                    </div>
                </form>
            </div>
        </main>
    </div>

    <script>
        // Brand-Model suggestions
        const brandModels = {
            'Toyota': ['Camry', 'Corolla', 'RAV4', 'Highlander', 'Prius', 'Tacoma', '4Runner', 'Sienna'],
            'Honda': ['Civic', 'Accord', 'CR-V', 'Pilot', 'Odyssey', 'HR-V', 'Fit'],
            'Ford': ['F-150', 'Escape', 'Explorer', 'Mustang', 'Focus', 'Edge', 'Ranger'],
            'Chevrolet': ['Silverado', 'Equinox', 'Malibu', 'Traverse', 'Camaro', 'Tahoe', 'Suburban'],
            'BMW': ['3 Series', '5 Series', 'X3', 'X5', 'X1', '7 Series'],
            'Mercedes-Benz': ['C-Class', 'E-Class', 'S-Class', 'GLC', 'GLE', 'A-Class'],
            'Audi': ['A4', 'A6', 'Q5', 'Q7', 'Q3', 'A3'],
            'Hyundai': ['Elantra', 'Sonata', 'Tucson', 'Santa Fe', 'Kona', 'Palisade'],
            'Kia': ['Sorento', 'Sportage', 'Telluride', 'Forte', 'Rio', 'Soul'],
            'Nissan': ['Altima', 'Rogue', 'Sentra', 'Pathfinder', 'Murano', 'Frontier'],
            'Volkswagen': ['Jetta', 'Passat', 'Tiguan', 'Atlas', 'Golf', 'Arteon'],
            'Tesla': ['Model S', 'Model 3', 'Model X', 'Model Y', 'Cybertruck']
        };
        
        function updateModels() {
            const brand = document.getElementById('brand').value;
            const modelInput = document.getElementById('model');
            
            if (brandModels[brand]) {
                // Create datalist for suggestions
                let datalist = document.getElementById('modelSuggestions');
                if (!datalist) {
                    datalist = document.createElement('datalist');
                    datalist.id = 'modelSuggestions';
                    document.body.appendChild(datalist);
                }
                
                // Clear existing options
                datalist.innerHTML = '';
                
                // Add new options
                brandModels[brand].forEach(model => {
                    const option = document.createElement('option');
                    option.value = model;
                    datalist.appendChild(option);
                });
                
                // Link datalist to input
                modelInput.setAttribute('list', 'modelSuggestions');
                modelInput.placeholder = `Select ${brand} model...`;
            } else {
                modelInput.removeAttribute('list');
                modelInput.placeholder = 'Enter vehicle model';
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
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Adding Vehicle...';
            submitBtn.disabled = true;
            
            setTimeout(() => {
                submitBtn.innerHTML = originalText;
                submitBtn.disabled = false;
            }, 2000);
        });
    </script>
</body>
</html>