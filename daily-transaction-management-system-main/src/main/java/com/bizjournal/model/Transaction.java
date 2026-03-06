package com.bizjournal.model;

import java.math.BigDecimal;
import java.sql.Date;

public class Transaction {
    private int id;
    private String type; // SALE, EXPENSE
    private String itemName;
    private int quantity;
    private BigDecimal amount;
    private Date transactionDate;
    private String description;

    public Transaction() {}

    public Transaction(int id, String type, String itemName, int quantity, BigDecimal amount, Date transactionDate, String description) {
        this.id = id;
        this.type = type;
        this.itemName = itemName;
        this.quantity = quantity;
        this.amount = amount;
        this.transactionDate = transactionDate;
        this.description = description;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getItemName() { return itemName; }
    public void setItemName(String itemName) { this.itemName = itemName; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public BigDecimal getAmount() { return amount; }
    public void setAmount(BigDecimal amount) { this.amount = amount; }

    public Date getTransactionDate() { return transactionDate; }
    public void setTransactionDate(Date transactionDate) { this.transactionDate = transactionDate; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
}
