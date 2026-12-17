package com.apex.gateway.action;

import com.apex.gateway.dao.DatabaseMock;
import com.apex.gateway.model.Transaction;
import com.apex.gateway.model.User;
import com.opensymphony.xwork2.Action;
import org.junit.Before;
import org.junit.Test;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static org.junit.Assert.*;

public class PaymentActionTest {

    private DatabaseMock db;

    @Before
    public void setUp() {
        db = DatabaseMock.getInstance();
    }

    @Test
    public void testAuthenticationSuccess() {
        User user = db.authenticate("demo", "demo123");
        assertNotNull("Demo user should authenticate successfully", user);
        assertEquals("Alex Mercer", user.getFullName());
    }

    @Test
    public void testAuthenticationFailure() {
        User user = db.authenticate("demo", "wrongpassword");
        assertNull("Invalid password should return null", user);
    }

    @Test
    public void testLoginAction() {
        LoginAction loginAction = new LoginAction();
        Map<String, Object> session = new HashMap<>();
        loginAction.setSession(session);

        loginAction.setUsername("admin");
        loginAction.setPassword("admin123");

        String result = loginAction.execute();
        assertEquals(Action.SUCCESS, result);
        assertNotNull("Session should contain currentUser", session.get("currentUser"));
        assertEquals("admin", session.get("username"));
    }

    @Test
    public void testPaymentProcessingAndDeduction() {
        User user = db.getUser("babu");
        assertNotNull(user);
        double startingBalance = user.getBalance();

        PaymentAction paymentAction = new PaymentAction();
        Map<String, Object> session = new HashMap<>();
        session.put("username", "babu");
        session.put("currentUser", user);
        paymentAction.setSession(session);

        paymentAction.setRecipientName("FinTech Cloud Corp");
        paymentAction.setRecipientAccount("ACC-9011-2233");
        paymentAction.setAmount(250.00);
        paymentAction.setCardNumber("4111 2222 3333 4444");
        paymentAction.setCardExpiry("12/28");
        paymentAction.setCardCvv("789");
        paymentAction.setDescription("API Modernization Gateway Fee");

        String result = paymentAction.execute();
        assertEquals(Action.SUCCESS, result);

        Transaction txn = paymentAction.getCreatedTransaction();
        assertNotNull(txn);
        assertEquals("SUCCESS", txn.getStatus());
        assertEquals("FinTech Cloud Corp", txn.getRecipientName());
        assertEquals(250.00, txn.getAmount(), 0.001);

        // Verify balance deducted
        User updatedUser = db.getUser("babu");
        assertEquals(startingBalance - 250.00, updatedUser.getBalance(), 0.001);

        // Verify recorded in transaction history
        List<Transaction> history = db.getTransactionsForUser("babu");
        assertTrue("History should contain the new transaction", history.contains(txn));
    }
}
