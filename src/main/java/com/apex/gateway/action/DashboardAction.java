package com.apex.gateway.action;

import com.apex.gateway.dao.DatabaseMock;
import com.apex.gateway.model.Transaction;
import com.apex.gateway.model.User;
import com.opensymphony.xwork2.ActionSupport;
import org.apache.struts2.interceptor.SessionAware;

import java.util.List;
import java.util.Map;

public class DashboardAction extends ActionSupport implements SessionAware {
    private static final long serialVersionUID = 1L;

    private Map<String, Object> session;
    private User user;
    private List<Transaction> recentTransactions;
    private int totalTransactions;
    private double totalVolume;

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

        recentTransactions = DatabaseMock.getInstance().getTransactionsForUser(username);
        totalTransactions = recentTransactions.size();

        totalVolume = 0.0;
        for (Transaction txn : recentTransactions) {
            if ("SUCCESS".equalsIgnoreCase(txn.getStatus())) {
                totalVolume += txn.getAmount();
            }
        }

        return SUCCESS;
    }

    @Override
    public void setSession(Map<String, Object> session) {
        this.session = session;
    }

    public User getUser() {
        return user;
    }

    public List<Transaction> getRecentTransactions() {
        return recentTransactions;
    }

    public int getTotalTransactions() {
        return totalTransactions;
    }

    public double getTotalVolume() {
        return totalVolume;
    }
}
