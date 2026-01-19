package com.automobile.autoflux.model;

import java.sql.Timestamp;

public class ServiceRequest {
    private int id;
    private int userId;
    private int vehicleId;
    private String serviceType;
    private String problemDescription;
    private String tokenNumber;
    private String status;
    private String priority;
    private Integer assignedStaffId;
    private Double estimatedCost;
    private Double actualCost;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    private Timestamp scheduledDate;
    
    // Additional fields for display
    private String vehicleNumber;
    private String brand;
    private String model;
    private String assignedStaffName;
    
    // Constructors
    public ServiceRequest() {}
    
    public ServiceRequest(int userId, int vehicleId, String serviceType, String problemDescription, String priority) {
        this.userId = userId;
        this.vehicleId = vehicleId;
        this.serviceType = serviceType;
        this.problemDescription = problemDescription;
        this.priority = priority;
    }
    
    // Getters and Setters (same as before, just change Date to Timestamp)
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public int getVehicleId() { return vehicleId; }
    public void setVehicleId(int vehicleId) { this.vehicleId = vehicleId; }
    
    public String getServiceType() { return serviceType; }
    public void setServiceType(String serviceType) { this.serviceType = serviceType; }
    
    public String getProblemDescription() { return problemDescription; }
    public void setProblemDescription(String problemDescription) { this.problemDescription = problemDescription; }
    
    public String getTokenNumber() { return tokenNumber; }
    public void setTokenNumber(String tokenNumber) { this.tokenNumber = tokenNumber; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getPriority() { return priority; }
    public void setPriority(String priority) { this.priority = priority; }
    
    public Integer getAssignedStaffId() { return assignedStaffId; }
    public void setAssignedStaffId(Integer assignedStaffId) { this.assignedStaffId = assignedStaffId; }
    
    public Double getEstimatedCost() { return estimatedCost; }
    public void setEstimatedCost(Double estimatedCost) { this.estimatedCost = estimatedCost; }
    
    public Double getActualCost() { return actualCost; }
    public void setActualCost(Double actualCost) { this.actualCost = actualCost; }
    
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
    
    public Timestamp getUpdatedAt() { return updatedAt; }
    public void setUpdatedAt(Timestamp updatedAt) { this.updatedAt = updatedAt; }
    
    public String getVehicleNumber() { return vehicleNumber; }
    public void setVehicleNumber(String vehicleNumber) { this.vehicleNumber = vehicleNumber; }
    
    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }
    
    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }
    
    public String getAssignedStaffName() { return assignedStaffName; }
    public void setAssignedStaffName(String assignedStaffName) { this.assignedStaffName = assignedStaffName; }
    public Timestamp getScheduledDate() {
        return scheduledDate;
    }
    
    public void setScheduledDate(Timestamp scheduledDate) {
        this.scheduledDate = scheduledDate;
    }
}