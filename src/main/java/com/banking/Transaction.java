package com.banking;

public class Transaction {
    private String date;
    private String type;
    private double amount;
    private String sender;
    private String recipient;

    public Transaction(String date, String type, double amount, String sender, String recipient) {
        this.date = date;
        this.type = type;
        this.amount = amount;
        this.sender = sender;
        this.recipient = recipient;
    }

    public String getDate() { return date; }
    public String getType() { return type; }
    public double getAmount() { return amount; }
    public String getSender() { return sender; }
    public String getRecipient() { return recipient; }
}