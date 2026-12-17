package com.apex.gateway.action;

import com.apex.gateway.dao.DatabaseMock;
import com.apex.gateway.model.Transaction;
import com.apex.gateway.model.User;
import com.opensymphony.xwork2.ActionSupport;
import org.apache.struts2.interceptor.SessionAware;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class TransactionHistoryAction extends ActionSupport implements SessionAware {
    private static final long serialVersionUID = 1L;

    private Map<String, Object> session;
    private User user;
    private List<Transaction> transactions;
    private String query;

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

        List<Transaction> allTxns = DatabaseMock.getInstance().getTransactionsForUser(username);

        if (query != null && !query.trim().isEmpty()) {
            String lower = query.trim().toLowerCase();
            transactions = new ArrayList<>();
            for (Transaction t : allTxns) {
                if (t.getRecipientName().toLowerCase().contains(lower) ||
                    t.getTransactionId().toLowerCase().contains(lower) ||
                    t.getDescription().toLowerCase().contains(lower) ||
                    t.getStatus().toLowerCase().contains(lower)) {
                    transactions.add(t);
                }
            }
        } else {
            transactions = allTxns;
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

    public List<Transaction> getTransactions() {
        return transactions;
    }

    public String getQuery() {
        return query;
    }

    public void setQuery(String query) {
        this.query = query;
    }
}
