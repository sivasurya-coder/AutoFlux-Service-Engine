package com.automobile.autoflux.model;

public class ServiceType {
    private int id;
    private String name;
    private int durationMinutes;
    private double cost;
    
    // Constructors
    public ServiceType() {}
    
    public ServiceType(String name, int durationMinutes, double cost) {
        this.name = name;
        this.durationMinutes = durationMinutes;
        this.cost = cost;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public int getDurationMinutes() { return durationMinutes; }
    public void setDurationMinutes(int durationMinutes) { this.durationMinutes = durationMinutes; }
    
    public double getCost() { return cost; }
    public void setCost(double cost) { this.cost = cost; }
}