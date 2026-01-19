<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*, java.text.DecimalFormat" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
        return;
    }
    
    List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
    List<ServiceType> serviceTypes = (List<ServiceType>) request.getAttribute("serviceTypes");
    
    if (vehicles == null) vehicles = new ArrayList<>();
    if (serviceTypes == null) serviceTypes = new ArrayList<>();
    
    String vehicleIdParam = request.getParameter("vehicleId");
    
    DecimalFormat currencyFormat = new DecimalFormat("$#,##0.00");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Service - AutoFlux</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/customer-dashboard.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        .booking-container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .booking-steps {
            display: flex;
            justify-content: space-between;
            margin-bottom: 2rem;
            position: relative;
        }
        
        .booking-steps::before {
            content: '';
            position: absolute;
            top: 15px;
            left: 0;
            right: 0;
            height: 2px;
            background: var(--border);
            z-index: 1;
        }
        
        .step {
            display: flex;
            flex-direction: column;
            align-items: center;
            position: relative;
            z-index: 2;
            flex: 1;
        }
        
        .step-icon {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: var(--surface);
            border: 2px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: var(--text-muted);
        }
        
        .step.active .step-icon {
            background: var(--primary-color);
            border-color: var(--primary-color);
            color: white;
        }
        
        .step-label {
            font-size: 0.875rem;
            color: var(--text-muted);
            text-align: center;
        }
        
        .step.active .step-label {
            color: var(--primary-color);
            font-weight: 600;
        }
        
        .booking-form {
            background: var(--surface);
            padding: 2rem;
            border-radius: 12px;
            box-shadow: var(--shadow);
        }
        
        .form-section {
            margin-bottom: 2rem;
            padding-bottom: 2rem;
            border-bottom: 1px solid var(--border);
        }
        
        .form-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }
        
        .form-section h3 {
            color: var(--text-primary);
            margin-bottom: 1.5rem;
            font-size: 1.25rem;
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
            transition: all 0.3s ease;
        }
        
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(99, 102, 241, 0.1);
        }
        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }
        
        .vehicle-card {
            border: 2px solid var(--border);
            border-radius: 8px;
            padding: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 1rem;
        }
        
        .vehicle-card:hover {
            border-color: var(--primary-color);
            transform: translateY(-2px);
        }
        
        .vehicle-card.selected {
            border-color: var(--primary-color);
            background: rgba(99, 102, 241, 0.05);
        }
        
        .service-card {
            border: 1px solid var(--border);
            border-radius: 8px;
            padding: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 1rem;
        }
        
        .service-card:hover {
            border-color: var(--primary-color);
            transform: translateY(-2px);
        }
        
        .service-card.selected {
            border-color: var(--primary-color);
            background: rgba(99, 102, 241, 0.05);
        }
        
        .cost-summary {
            background: var(--background);
            border-radius: 8px;
            padding: 1.5rem;
            margin-top: 2rem;
        }
        
        .cost-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 1rem;
            color: var(--text-secondary);
        }
        
        .cost-total {
            display: flex;
            justify-content: space-between;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 2px solid var(--border);
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--text-primary);
        }
        
        .form-actions {
            display: flex;
            justify-content: space-between;
            margin-top: 2rem;
        }
        
        .alert {
            padding: 1rem;
            border-radius: 8px;
            margin-bottom: 1.5rem;
        }
        
        .alert-warning {
            background: #fef3c7;
            color: #92400e;
            border: 1px solid #fde68a;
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
                <a href="${pageContext.request.contextPath}/services?action=history" class="nav-item">
                    <div class="nav-icon">
                        <i class="fas fa-history"></i>
                    </div>
                    <span class="nav-text">Service History</span>
                </a>
            </nav>
        </aside>

        <main class="main-content">
            <div class="page-header">
                <h1>Book New Service</h1>
                <button class="btn btn-secondary" onclick="location.href='${pageContext.request.contextPath}/services'">
                    <i class="fas fa-times"></i> Cancel
                </button>
            </div>
            
            <% if (vehicles.isEmpty()) { %>
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle"></i>
                    You don't have any vehicles. <a href="${pageContext.request.contextPath}/vehicles?action=add">Add a vehicle first</a> to book a service.
                </div>
            <% } %>
            
            <div class="booking-container">
                <!-- Booking Steps -->
                <div class="booking-steps">
                    <div class="step active" id="step1">
                        <div class="step-icon">1</div>
                        <div class="step-label">Select Vehicle</div>
                    </div>
                    <div class="step" id="step2">
                        <div class="step-icon">2</div>
                        <div class="step-label">Service Details</div>
                    </div>
                    <div class="step" id="step3">
                        <div class="step-icon">3</div>
                        <div class="step-label">Confirmation</div>
                    </div>
                </div>
                
                <!-- Booking Form -->
                <form action="${pageContext.request.contextPath}/services" method="post" class="booking-form" id="bookingForm">
                    <input type="hidden" name="action" value="create">
                    <input type="hidden" id="estimatedCost" name="estimatedCost" value="0">
                    
                    <!-- Step 1: Vehicle Selection -->
                    <div class="form-section" id="vehicleSection">
                        <h3>Select Vehicle</h3>
                        
                        <% if (vehicles.isEmpty()) { %>
                            <div class="alert alert-warning">
                                <i class="fas fa-car"></i>
                                No vehicles found. Please add a vehicle first.
                            </div>
                            <div class="form-actions">
                                <button type="button" class="btn btn-secondary" onclick="history.back()">
                                    Go Back
                                </button>
                                <button type="button" class="btn btn-primary" onclick="location.href='${pageContext.request.contextPath}/vehicles?action=add'">
                                    <i class="fas fa-plus"></i> Add Vehicle
                                </button>
                            </div>
                        <% } else { 
                            for (Vehicle vehicle : vehicles) { 
                                boolean isSelected = (vehicleIdParam != null && vehicleIdParam.equals(String.valueOf(vehicle.getId())));
                        %>
                            <div class="vehicle-card <%= isSelected ? "selected" : "" %>" 
                                 data-vehicle-id="<%= vehicle.getId() %>"
                                 onclick="selectVehicle(this, <%= vehicle.getId() %>)">
                                <div style="display: flex; align-items: center; gap: 1rem;">
                                    <div class="vehicle-icon" style="background: var(--primary-color); color: white; width: 3rem; height: 3rem; border-radius: 8px; display: flex; align-items: center; justify-content: center;">
                                        <i class="fas fa-car-side"></i>
                                    </div>
                                    <div>
                                        <h4 style="margin: 0 0 0.25rem 0;"><%= vehicle.getBrand() %> <%= vehicle.getModel() %></h4>
                                        <p style="margin: 0; color: var(--text-secondary); font-size: 0.875rem;">
                                            <%= vehicle.getYear() %> • <%= vehicle.getColor() != null ? vehicle.getColor() : "N/A" %> • 
                                            <%= vehicle.getVehicleNumber() != null ? vehicle.getVehicleNumber() : "No Plate" %>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        <% } 
                        } %>
                    </div>
                    
                    <!-- Step 2: Service Details (initially hidden) -->
                    <div class="form-section" id="serviceSection" style="display: none;">
                        <h3>Service Details</h3>
                        
                        <div class="form-group">
                            <label for="serviceType">Service Type</label>
                            <select id="serviceType" name="serviceType" required onchange="updateServiceCost()">
                                <option value="">Select Service Type</option>
                                <% for (ServiceType serviceType : serviceTypes) { %>
                                    <option value="<%= serviceType.getName() %>" data-cost="<%= serviceType.getCost() %>" data-duration="<%= serviceType.getDurationMinutes() %>">
                                        <%= serviceType.getName() %> - <%= currencyFormat.format(serviceType.getCost()) %> (<%= serviceType.getDurationMinutes() %> mins)
                                    </option>
                                <% } %>
                                <option value="custom">Custom Service</option>
                            </select>
                        </div>
                        
                        <div id="customServiceFields" style="display: none;">
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="customServiceName">Service Name</label>
                                    <input type="text" id="customServiceName" name="customServiceName" placeholder="Enter service name">
                                </div>
                                <div class="form-group">
                                    <label for="customServiceCost">Estimated Cost</label>
                                    <input type="number" id="customServiceCost" name="customServiceCost" placeholder="0.00" step="0.01" min="0">
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="problemDescription">Problem Description *</label>
                            <textarea id="problemDescription" name="problemDescription" rows="4" 
                                      placeholder="Describe the issue with your vehicle..." required></textarea>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="scheduledDate">Preferred Date</label>
                                <input type="date" id="scheduledDate" name="scheduledDate" 
                                       min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                            </div>
                            <div class="form-group">
                                <label for="priority">Priority</label>
                                <select id="priority" name="priority">
                                    <option value="low">Low</option>
                                    <option value="medium" selected>Medium</option>
                                    <option value="high">High</option>
                                    <option value="urgent">Urgent</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Step 3: Cost Summary (initially hidden) -->
                    <div class="form-section" id="summarySection" style="display: none;">
                        <h3>Cost Summary</h3>
                        
                        <div class="cost-summary">
                            <div class="cost-item">
                                <span>Service Cost:</span>
                                <span id="serviceCostDisplay">$0.00</span>
                            </div>
                            <div class="cost-item">
                                <span>Labor Charges:</span>
                                <span id="laborCostDisplay">$50.00</span>
                            </div>
                            <div class="cost-item">
                                <span>Tax (18%):</span>
                                <span id="taxDisplay">$0.00</span>
                            </div>
                            <div class="cost-total">
                                <strong>Estimated Total:</strong>
                                <strong id="totalCostDisplay">$0.00</strong>
                            </div>
                        </div>
                        
                        <div class="form-group" style="margin-top: 1.5rem;">
                            <label>
                                <input type="checkbox" id="termsAgreement" required>
                                I agree to the <a href="#" style="color: var(--primary-color);">Terms of Service</a> and understand that this is an estimated cost.
                            </label>
                        </div>
                    </div>
                    
                    <!-- Form Actions -->
                    <div class="form-actions">
                        <button type="button" class="btn btn-secondary" id="prevBtn" style="display: none;" onclick="prevStep()">
                            <i class="fas fa-arrow-left"></i> Previous
                        </button>
                        <button type="button" class="btn btn-primary" id="nextBtn" onclick="nextStep()" <%= vehicles.isEmpty() ? "disabled" : "" %>>
                            Next <i class="fas fa-arrow-right"></i>
                        </button>
                        <button type="submit" class="btn btn-success" id="submitBtn" style="display: none;">
                            <i class="fas fa-calendar-check"></i> Confirm Booking
                        </button>
                    </div>
                </form>
            </div>
        </main>
    </div>

    <script>
        let currentStep = 1;
        let selectedVehicleId = <%= vehicleIdParam != null ? vehicleIdParam : "null" %>;
        let selectedServiceCost = 0;
        
        // Initialize if vehicleId is passed in URL
        if (selectedVehicleId) {
            document.querySelector(`.vehicle-card[data-vehicle-id="${selectedVehicleId}"]`)?.classList.add('selected');
        }
        
        function selectVehicle(card, vehicleId) {
            // Remove selection from all cards
            document.querySelectorAll('.vehicle-card').forEach(c => {
                c.classList.remove('selected');
            });
            
            // Add selection to clicked card
            card.classList.add('selected');
            selectedVehicleId = vehicleId;
            
            // Enable next button
            document.getElementById('nextBtn').disabled = false;
        }
        
        function updateServiceCost() {
            const serviceSelect = document.getElementById('serviceType');
            const selectedOption = serviceSelect.options[serviceSelect.selectedIndex];
            
            if (selectedOption.value === 'custom') {
                document.getElementById('customServiceFields').style.display = 'block';
                selectedServiceCost = parseFloat(document.getElementById('customServiceCost').value) || 0;
            } else {
                document.getElementById('customServiceFields').style.display = 'none';
                selectedServiceCost = parseFloat(selectedOption.dataset.cost) || 0;
            }
            
            updateCostSummary();
        }
        
        function updateCostSummary() {
            const serviceCost = selectedServiceCost;
            const laborCost = 50.00;
            const subtotal = serviceCost + laborCost;
            const tax = subtotal * 0.18;
            const total = subtotal + tax;
            
            document.getElementById('serviceCostDisplay').textContent = '$' + serviceCost.toFixed(2);
            document.getElementById('laborCostDisplay').textContent = '$' + laborCost.toFixed(2);
            document.getElementById('taxDisplay').textContent = '$' + tax.toFixed(2);
            document.getElementById('totalCostDisplay').textContent = '$' + total.toFixed(2);
            
            // Update hidden field
            document.getElementById('estimatedCost').value = total;
        }
        
        function nextStep() {
            if (currentStep === 1) {
                // Validate vehicle selection
                if (!selectedVehicleId) {
                    alert('Please select a vehicle');
                    return;
                }
                
                // Add vehicleId to form
                const vehicleInput = document.createElement('input');
                vehicleInput.type = 'hidden';
                vehicleInput.name = 'vehicleId';
                vehicleInput.value = selectedVehicleId;
                document.getElementById('bookingForm').appendChild(vehicleInput);
                
                // Show next section
                document.getElementById('vehicleSection').style.display = 'none';
                document.getElementById('serviceSection').style.display = 'block';
                document.getElementById('prevBtn').style.display = 'inline-flex';
                
                // Update steps
                document.getElementById('step1').classList.remove('active');
                document.getElementById('step2').classList.add('active');
                
                currentStep = 2;
                
            } else if (currentStep === 2) {
                // Validate service selection
                const serviceType = document.getElementById('serviceType').value;
                const problemDescription = document.getElementById('problemDescription').value;
                
                if (!serviceType) {
                    alert('Please select a service type');
                    return;
                }
                
                if (!problemDescription.trim()) {
                    alert('Please describe the problem');
                    return;
                }
                
                // Update cost summary
                updateCostSummary();
                
                // Show summary section
                document.getElementById('serviceSection').style.display = 'none';
                document.getElementById('summarySection').style.display = 'block';
                document.getElementById('nextBtn').style.display = 'none';
                document.getElementById('submitBtn').style.display = 'inline-flex';
                
                // Update steps
                document.getElementById('step2').classList.remove('active');
                document.getElementById('step3').classList.add('active');
                
                currentStep = 3;
            }
        }
        
        function prevStep() {
            if (currentStep === 2) {
                // Go back to vehicle selection
                document.getElementById('serviceSection').style.display = 'none';
                document.getElementById('vehicleSection').style.display = 'block';
                document.getElementById('prevBtn').style.display = 'none';
                
                // Update steps
                document.getElementById('step2').classList.remove('active');
                document.getElementById('step1').classList.add('active');
                
                currentStep = 1;
                
            } else if (currentStep === 3) {
                // Go back to service details
                document.getElementById('summarySection').style.display = 'none';
                document.getElementById('serviceSection').style.display = 'block';
                document.getElementById('nextBtn').style.display = 'inline-flex';
                document.getElementById('submitBtn').style.display = 'none';
                
                // Update steps
                document.getElementById('step3').classList.remove('active');
                document.getElementById('step2').classList.add('active');
                
                currentStep = 2;
            }
        }
        
        // Event listeners
        document.getElementById('customServiceCost')?.addEventListener('input', updateServiceCost);
        document.getElementById('serviceType')?.addEventListener('change', updateServiceCost);
        
        // Form submission
        document.getElementById('bookingForm').addEventListener('submit', function(e) {
            if (!document.getElementById('termsAgreement').checked) {
                e.preventDefault();
                alert('Please agree to the terms and conditions');
                return false;
            }
            
            // Show loading state
            const submitBtn = document.getElementById('submitBtn');
            const originalText = submitBtn.innerHTML;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Booking Service...';
            submitBtn.disabled = true;
            
            // Allow form to submit
            return true;
        });
        
        // Custom service field handling
        document.getElementById('serviceType')?.addEventListener('change', function() {
            if (this.value === 'custom') {
                document.getElementById('customServiceFields').style.display = 'block';
                document.getElementById('customServiceName').required = true;
                document.getElementById('customServiceCost').required = true;
            } else {
                document.getElementById('customServiceFields').style.display = 'none';
                document.getElementById('customServiceName').required = false;
                document.getElementById('customServiceCost').required = false;
            }
        });
    </script>
</body>
</html>