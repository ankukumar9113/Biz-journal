package com.bizjournal.model;

import java.math.BigDecimal;
import java.sql.Date;

public class CreditSale {
    private int id;
    private String customerName;
    private String itemDetails;
    private BigDecimal amountDue;
    private Date dueDate;
    private String status; // PENDING, PAID

    public CreditSale() {}

    public CreditSale(int id, String customerName, String itemDetails, BigDecimal amountDue, Date dueDate, String status) {
        this.id = id;
        this.customerName = customerName;
        this.itemDetails = itemDetails;
        this.amountDue = amountDue;
        this.dueDate = dueDate;
        this.status = status;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public String getItemDetails() { return itemDetails; }
    public void setItemDetails(String itemDetails) { this.itemDetails = itemDetails; }

    public BigDecimal getAmountDue() { return amountDue; }
    public void setAmountDue(BigDecimal amountDue) { this.amountDue = amountDue; }

    public Date getDueDate() { return dueDate; }
    public void setDueDate(Date dueDate) { this.dueDate = dueDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
