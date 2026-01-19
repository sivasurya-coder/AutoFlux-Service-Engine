<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.automobile.autoflux.model.*, java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Service - AutoFlux</title>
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
                    <h1>Add New Service</h1>
                    <p>Create a new service request for a vehicle</p>
                </div>
                <div class="header-actions">
                    <a href="${pageContext.request.contextPath}/manage-queue" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i>
                        Back to Queue
                    </a>
                </div>
            </div>

            <!-- Service Form -->
            <div class="form-container">
                <div class="form-card">
                    <div class="card-header">
                        <h3>Service Request Details</h3>
                        <i class="fas fa-tools"></i>
                    </div>
                    
                    <form id="serviceForm" method="post" action="${pageContext.request.contextPath}/add-services" class="service-form">
                        <!-- Vehicle Selection -->
                        <div class="form-section">
                            <h4 class="section-title">
                                <i class="fas fa-car"></i>
                                Vehicle Information
                            </h4>
                            <div class="form-group">
                                <label for="vehicleId">Select Vehicle *</label>
                                <select id="vehicleId" name="vehicleId" required class="form-select">
                                    <option value="">Choose a vehicle...</option>
                                    <% 
                                        List<Vehicle> vehicles = (List<Vehicle>) request.getAttribute("vehicles");
                                        if (vehicles != null) {
                                            for (Vehicle vehicle : vehicles) {
                                    %>
                                    <option value="<%= vehicle.getId() %>">
                                        <%= vehicle.getBrand() %> <%= vehicle.getModel() %> - <%= vehicle.getVehicleNumber() %>
                                    </option>
                                    <% 
                                            }
                                        }
                                    %>
                                </select>
                            </div>
                            
                            <div class="vehicle-preview" id="vehiclePreview" style="display: none;">
                                <div class="preview-card">
                                    <div class="preview-header">
                                        <h4>Vehicle Details</h4>
                                    </div>
                                    <div class="preview-content">
                                        <div class="preview-item">
                                            <span class="preview-label">Brand:</span>
                                            <span class="preview-value" id="previewBrand">-</span>
                                        </div>
                                        <div class="preview-item">
                                            <span class="preview-label">Model:</span>
                                            <span class="preview-value" id="previewModel">-</span>
                                        </div>
                                        <div class="preview-item">
                                            <span class="preview-label">Year:</span>
                                            <span class="preview-value" id="previewYear">-</span>
                                        </div>
                                        <div class="preview-item">
                                            <span class="preview-label">Color:</span>
                                            <span class="preview-value" id="previewColor">-</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Service Type -->
                        <div class="form-section">
                            <h4 class="section-title">
                                <i class="fas fa-cog"></i>
                                Service Details
                            </h4>
                            
                            <div class="service-type-selection">
                                <label>Service Type *</label>
                                <div class="service-options">
                                    <div class="option-group">
                                        <label class="option-label">Predefined Services</label>
                                        <div class="service-cards">
                                            <% 
                                                List<ServiceType> serviceTypes = (List<ServiceType>) request.getAttribute("serviceTypes");
                                                if (serviceTypes != null) {
                                                    for (ServiceType serviceType : serviceTypes) {
                                            %>
                                            <div class="service-card-option" data-service="<%= serviceType.getName() %>" data-cost="<%= serviceType.getCost() %>">
                                                <div class="service-option-header">
                                                    <h5><%= serviceType.getName() %></h5>
                                                    <span class="service-cost">$<%= serviceType.getCost() %></span>
                                                </div>
                                                <div class="service-option-details">
                                                    <span class="duration">
                                                        <i class="fas fa-clock"></i>
                                                        <%= serviceType.getDurationMinutes() %> mins
                                                    </span>
                                                </div>
                                            </div>
                                            <% 
                                                    }
                                                }
                                            %>
                                        </div>
                                    </div>
                                    
                                    <div class="option-group">
                                        <label class="option-label">Custom Service</label>
                                        <div class="custom-service-option">
                                            <input type="text" id="customService" name="customService" 
                                                   placeholder="Enter custom service name" class="form-input">
                                            <div class="form-group">
                                                <label for="estimatedCost">Estimated Cost ($)</label>
                                                <input type="number" id="estimatedCost" name="estimatedCost" 
                                                       step="0.01" min="0" class="form-input" placeholder="0.00">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="problemDescription">Problem Description *</label>
                                <textarea id="problemDescription" name="problemDescription" 
                                          required rows="4" class="form-textarea"
                                          placeholder="Describe the problem or service requirements..."></textarea>
                            </div>

                            <div class="form-group">
                                <label for="priority">Priority Level *</label>
                                <select id="priority" name="priority" required class="form-select">
                                    <option value="low">Low Priority</option>
                                    <option value="medium" selected>Medium Priority</option>
                                    <option value="high">High Priority</option>
                                    <option value="urgent">Urgent</option>
                                </select>
                            </div>
                        </div>

                        <!-- Cost Summary -->
                        <div class="form-section">
                            <h4 class="section-title">
                                <i class="fas fa-dollar-sign"></i>
                                Cost Summary
                            </h4>
                            <div class="cost-summary">
                                <div class="cost-item">
                                    <span class="cost-label">Service Cost:</span>
                                    <span class="cost-value" id="serviceCost">$0.00</span>
                                </div>
                                <div class="cost-item">
                                    <span class="cost-label">Additional Parts:</span>
                                    <span class="cost-value" id="partsCost">$0.00</span>
                                </div>
                                <div class="cost-divider"></div>
                                <div class="cost-item total">
                                    <span class="cost-label">Estimated Total:</span>
                                    <span class="cost-value" id="totalCost">$0.00</span>
                                </div>
                            </div>
                        </div>

                        <!-- Form Actions -->
                        <div class="form-actions">
                            <button type="button" class="btn btn-secondary" onclick="resetForm()">
                                <i class="fas fa-redo"></i>
                                Reset Form
                            </button>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-plus-circle"></i>
                                Create Service Request
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </main>
    </div>

    <script src="${pageContext.request.contextPath}/js/service-management.js"></script>
</body>
</html>