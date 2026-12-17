package com.apex.gateway.action;

import com.apex.gateway.dao.DatabaseMock;
import com.apex.gateway.model.User;
import com.opensymphony.xwork2.ActionSupport;
import org.apache.struts2.interceptor.SessionAware;

import java.util.Map;

public class LoginAction extends ActionSupport implements SessionAware {
    private static final long serialVersionUID = 1L;

    private String username;
    private String password;
    private Map<String, Object> session;

    @Override
    public String execute() {
        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            addActionError("Username and password are required.");
            return INPUT;
        }

        User user = DatabaseMock.getInstance().authenticate(username, password);
        if (user != null) {
            session.put("currentUser", user);
            session.put("username", user.getUsername());
            return SUCCESS;
        } else {
            addActionError("Invalid credentials. Try demo / demo123, admin / admin123, or babu / password");
            return ERROR;
        }
    }

    @Override
    public void setSession(Map<String, Object> session) {
        this.session = session;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
