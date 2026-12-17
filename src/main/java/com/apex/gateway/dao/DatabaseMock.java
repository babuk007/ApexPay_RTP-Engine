package com.apex.gateway.dao;

import com.apex.gateway.model.Transaction;
import com.apex.gateway.model.User;

import java.util.*;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CopyOnWriteArrayList;

/**
 * Legacy in-memory mock database representing a monolithic shared data store.
 * Perfect demonstration target for migration to Cloud SQL / DynamoDB / Aurora.
 */
public class DatabaseMock {
    private static DatabaseMock instance;

    private final Map<String, User> userTable = new ConcurrentHashMap<>();
    private final List<Transaction> transactionTable = new CopyOnWriteArrayList<>();

    private DatabaseMock() {
        initDefaultData();
    }

    public static synchronized DatabaseMock getInstance() {
        if (instance == null) {
            instance = new DatabaseMock();
        }
        return instance;
    }

    private void initDefaultData() {
        // Seed Users
        User user1 = new User("demo", "demo123", "Alex Mercer", "alex.mercer@apexfin.com", "ACC-7890-1122", 5420.50, "USD");
        User user2 = new User("admin", "admin123", "Apex Enterprise Admin", "admin@apexfin.com", "ACC-1000-0001", 15200.00, "USD");
        User user3 = new User("babu", "password", "Babu Kesavan", "babu.kesavan@apexfin.com", "ACC-9921-4455", 24750.75, "USD");

        userTable.put(user1.getUsername().toLowerCase(), user1);
        userTable.put(user2.getUsername().toLowerCase(), user2);
        userTable.put(user3.getUsername().toLowerCase(), user3);

        // Seed initial transactions
        Transaction t1 = new Transaction("TXN-90214", "demo", "Acme Cloud Services", "ACC-3341-9901",
                450.00, "USD", "SUCCESS", "Monthly Cloud Hosting Subscription", "**** **** **** 4242");
        t1.setTimestamp("2026-12-10 14:22:10");

        Transaction t2 = new Transaction("TXN-90215", "demo", "Global Logistics Corp", "ACC-6612-8812",
                1250.00, "USD", "SUCCESS", "Supply Chain Freight Settlement", "**** **** **** 8819");
        t2.setTimestamp("2026-12-12 09:15:43");

        Transaction t3 = new Transaction("TXN-90216", "demo", "CyberGuard Security", "ACC-1102-4411",
                320.00, "USD", "SUCCESS", "Annual SSL & API Security License", "**** **** **** 4242");
        t3.setTimestamp("2026-12-14 18:40:02");

        Transaction t4 = new Transaction("TXN-90217", "babu", "AWS EMEA Cloud", "ACC-0044-8899",
                1499.00, "USD", "SUCCESS", "Direct Connect Enterprise Link", "**** **** **** 1099");
        t4.setTimestamp("2026-12-15 11:05:20");

        transactionTable.add(t1);
        transactionTable.add(t2);
        transactionTable.add(t3);
        transactionTable.add(t4);
    }

    public User authenticate(String username, String password) {
        if (username == null || password == null) return null;
        User user = userTable.get(username.trim().toLowerCase());
        if (user != null && user.getPassword().equals(password.trim())) {
            return user;
        }
        return null;
    }

    public User getUser(String username) {
        if (username == null) return null;
        return userTable.get(username.trim().toLowerCase());
    }

    public void updateUser(User user) {
        if (user != null && user.getUsername() != null) {
            userTable.put(user.getUsername().toLowerCase(), user);
        }
    }

    public synchronized void recordTransaction(Transaction transaction) {
        if (transaction != null) {
            transactionTable.add(0, transaction); // Most recent first
        }
    }

    public List<Transaction> getTransactionsForUser(String username) {
        List<Transaction> userTxns = new ArrayList<>();
        if (username == null) return userTxns;

        for (Transaction txn : transactionTable) {
            if (username.equalsIgnoreCase(txn.getUsername())) {
                userTxns.add(txn);
            }
        }
        return userTxns;
    }
}
