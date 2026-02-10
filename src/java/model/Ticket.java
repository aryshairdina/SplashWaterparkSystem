package model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Ticket {
    private int ticketId;
    private int userId;
    private String purchaseDate; // Keep as String for simplicity
    private String visitDate;
    private String ticketType;
    private double totalAmount; // Java's Double works with SQL DECIMAL
    private String paymentMethod;
    private int adultQuantity;
    private int kidQuantity;
    private int seniorQuantity;
    private String email;
    private String phoneNumber;
    private String fullName;

    // Getters and Setters
    public int getTicketId() { return ticketId; }
    public void setTicketId(int ticketId) { this.ticketId = ticketId; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getPurchaseDate() { return purchaseDate; }
    public void setPurchaseDate(String purchaseDate) { this.purchaseDate = purchaseDate; }
    public String getVisitDate() { return visitDate; }
    public void setVisitDate(String visitDate) { this.visitDate = visitDate; }
    public String getTicketType() { return ticketType; }
    public void setTicketType(String ticketType) { this.ticketType = ticketType; }
    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }
    public String getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }
    public int getAdultQuantity() { return adultQuantity; }
    public void setAdultQuantity(int adultQuantity) { this.adultQuantity = adultQuantity; }
    public int getKidQuantity() { return kidQuantity; }
    public void setKidQuantity(int kidQuantity) { this.kidQuantity = kidQuantity; }
    public int getSeniorQuantity() { return seniorQuantity; }
    public void setSeniorQuantity(int seniorQuantity) { this.seniorQuantity = seniorQuantity; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhoneNumber() { return phoneNumber; }
    public void setPhoneNumber(String phoneNumber) { this.phoneNumber = phoneNumber; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    
}
