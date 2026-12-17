package com.apex.gateway.action;

import com.apex.gateway.dao.DatabaseMock;
import com.apex.gateway.model.Transaction;
import com.apex.gateway.model.User;
import com.opensymphony.xwork2.ActionSupport;
import org.apache.struts2.interceptor.SessionAware;

import java.util.Map;
import java.util.Random;

public class PaymentAction extends ActionSupport implements SessionAware {
    private static final long serialVersionUID = 1L;

    private Map<String, Object> session;
    private User user;

    // Payment Form fields
    private String recipientName;
    private String recipientAccount;
    private double amount;
    private String currency = "USD";
    private String description;
    private String cardNumber;
    private String cardExpiry;
    private String cardCvv;

    // Output field
    private Transaction createdTransaction;

    @Override
    public String input() {
        String username = (String) session.get("username");
        if (username == null) {
            return LOGIN;
        }
        user = DatabaseMock.getInstance().getUser(username);
        return INPUT;
    }

    @Override
    public String execute() {
        String username = (String) session.get("username");
        if (username == null) {
            return LOGIN;
        }

        user = DatabaseMock.getInstance().getUser(username);
        if (user == null) {
            return LOGIN;
        }

        // Server-side validation
        if (recipientName == null || recipientName.trim().isEmpty()) {
            addActionError("Recipient name cannot be blank.");
            return ERROR;
        }
        if (recipientAccount == null || recipientAccount.trim().isEmpty()) {
            addActionError("Recipient account number is required.");
            return ERROR;
        }
        if (amount <= 0) {
            addActionError("Payment amount must be greater than zero.");
            return ERROR;
        }
        if (amount > user.getBalance()) {
            addActionError(String.format("Insufficient balance. Available: $%.2f, Requested: $%.2f", user.getBalance(), amount));
            return ERROR;
        }
        if (cardNumber == null || cardNumber.replaceAll("\\s+", "").length() < 12) {
            addActionError("Please provide a valid 16-digit credit card number.");
            return ERROR;
        }
        if (cardCvv == null || cardCvv.trim().length() < 3) {
            addActionError("Invalid security CVV code.");
            return ERROR;
        }

        // Card Masking
        String cleanCard = cardNumber.replaceAll("\\s+", "");
        String last4 = cleanCard.substring(cleanCard.length() - 4);
        String masked = "**** **** **** " + last4;

        // Balance deduction
        double newBalance = user.getBalance() - amount;
        user.setBalance(newBalance);
        DatabaseMock.getInstance().updateUser(user);

        // Generate Transaction
        String txnId = "TXN-" + (100000 + new Random().nextInt(900000));
        createdTransaction = new Transaction(
                txnId,
                user.getUsername(),
                recipientName.trim(),
                recipientAccount.trim(),
                amount,
                currency,
                "SUCCESS",
                (description != null && !description.trim().isEmpty()) ? description.trim() : "Direct Merchant Settlement",
                masked
        );

        DatabaseMock.getInstance().recordTransaction(createdTransaction);
        return SUCCESS;
    }

    @Override
    public void setSession(Map<String, Object> session) {
        this.session = session;
    }

    public User getUser() {
        return user;
    }

    public String getRecipientName() {
        return recipientName;
    }

    public void setRecipientName(String recipientName) {
        this.recipientName = recipientName;
    }

    public String getRecipientAccount() {
        return recipientAccount;
    }

    public void setRecipientAccount(String recipientAccount) {
        this.recipientAccount = recipientAccount;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getCurrency() {
        return currency;
    }

    public void setCurrency(String currency) {
        this.currency = currency;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCardNumber() {
        return cardNumber;
    }

    public void setCardNumber(String cardNumber) {
        this.cardNumber = cardNumber;
    }

    public String getCardExpiry() {
        return cardExpiry;
    }

    public void setCardExpiry(String cardExpiry) {
        this.cardExpiry = cardExpiry;
    }

    public String getCardCvv() {
        return cardCvv;
    }

    public void setCardCvv(String cardCvv) {
        this.cardCvv = cardCvv;
    }

    public Transaction getCreatedTransaction() {
        return createdTransaction;
    }
}
