package com.automobile.autoflux.model;

import java.sql.Timestamp;

public class Vehicle {
    private int id;
    private int userId;
    private String vehicleNumber;
    private String  VehicleType;
    private String brand;
    private String model;
    private int year;
    private String color;
    private String fuelType;
    private Timestamp lastServiceDate;
    private Timestamp createdAt;
    
    // Constructors
    public Vehicle() {}
    
    public Vehicle(int userId, String vehicleNumber, String brand, String model, int year, String color, String fuelType,Timestamp createdAt) {
        this.userId = userId;
        this.vehicleNumber = vehicleNumber;
        this.VehicleType=VehicleType;
        this.brand = brand;
        this.model = model;
        this.year = year;
        this.color = color;
        this.fuelType = fuelType;
        this.createdAt=createdAt;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public String getVehicleType() { return VehicleType; }
    public void setVehicleType(String VehicleType) { this.VehicleType = VehicleType; }
    
    public String getVehicleNumber() { return vehicleNumber; }
    public void setVehicleNumber(String vehicleNumber) { this.vehicleNumber = vehicleNumber; }
    
    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }
    
    public String getModel() { return model; }
    public void setModel(String model) { this.model = model; }
    
    public int getYear() { return year; }
    public void setYear(int year) { this.year = year; }
    
    public String getColor() { return color; }
    public void setColor(String color) { this.color = color; }
    
    public String getFuelType() { return fuelType; }
    public void setFuelType(String fuelType) { this.fuelType = fuelType; }
    
    public Timestamp getLastServiceDate() { return lastServiceDate; }
    public void setLastServiceDate(Timestamp lastServiceDate) { this.lastServiceDate = lastServiceDate; }
    
    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }
}