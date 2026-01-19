package com.automobile.autoflux.model;

import java.time.LocalDateTime;

public class HelpRequest {
    private int id;
    private int userId;
    private String subject;
    private String message;
    private String status;
    private String adminNotes;
    private LocalDateTime createdAt;
    private String username; // Add this field
    
    // Constructors, Getters and Setters
    public HelpRequest() {}
    
    public HelpRequest(int userId, String subject, String message) {
        this.userId = userId;
        this.subject = subject;
        this.message = message;
        this.status = "open";
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }
    
    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getAdminNotes() { return adminNotes; }
    public void setAdminNotes(String adminNotes) { this.adminNotes = adminNotes; }
    
    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
    
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
}