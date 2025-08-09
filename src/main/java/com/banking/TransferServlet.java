package com.banking;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class TransferServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String sender = (String) session.getAttribute("email");
        String recipient = request.getParameter("recipient");
        double amount = Double.parseDouble(request.getParameter("amount"));

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);

            // 1. Check sender balance
            PreparedStatement checkSender = conn.prepareStatement("SELECT balance FROM users WHERE email = ?");
            checkSender.setString(1, sender);
            ResultSet rsSender = checkSender.executeQuery();

            if (!rsSender.next() || rsSender.getDouble("balance") < amount) {
                request.setAttribute("error", "Insufficient balance.");
                request.getRequestDispatcher("transfer.jsp").forward(request, response);
                return;
            }

            // 2. Check recipient exists
            PreparedStatement checkRecipient = conn.prepareStatement("SELECT balance FROM users WHERE email = ?");
            checkRecipient.setString(1, recipient);
            ResultSet rsRecipient = checkRecipient.executeQuery();

            if (!rsRecipient.next()) {
                request.setAttribute("error", "Recipient not found.");
                request.getRequestDispatcher("transfer.jsp").forward(request, response);
                return;
            }

            // 3. Deduct from sender
            PreparedStatement updateSender = conn.prepareStatement("UPDATE users SET balance = balance - ? WHERE email = ?");
            updateSender.setDouble(1, amount);
            updateSender.setString(2, sender);
            updateSender.executeUpdate();

            // 4. Credit to recipient
            PreparedStatement updateRecipient = conn.prepareStatement("UPDATE users SET balance = balance + ? WHERE email = ?");
            updateRecipient.setDouble(1, amount);
            updateRecipient.setString(2, recipient);
            updateRecipient.executeUpdate();

            // 5. Log sender's transaction
            PreparedStatement insertSenderTxn = conn.prepareStatement(
                "INSERT INTO transactions (email, type, amount, sender, recipient, date) VALUES (?, ?, ?, ?, ?, NOW())"
            );
            insertSenderTxn.setString(1, sender);
            insertSenderTxn.setString(2, "transfer");
            insertSenderTxn.setDouble(3, amount);
            insertSenderTxn.setString(4, "Self");
            insertSenderTxn.setString(5, recipient);
            insertSenderTxn.executeUpdate();

            // 6. Log recipient's transaction
            PreparedStatement insertRecipientTxn = conn.prepareStatement(
                "INSERT INTO transactions (email, type, amount, sender, recipient, date) VALUES (?, ?, ?, ?, ?, NOW())"
            );
            insertRecipientTxn.setString(1, recipient);
            insertRecipientTxn.setString(2, "received");
            insertRecipientTxn.setDouble(3, amount);
            insertRecipientTxn.setString(4, sender);
            insertRecipientTxn.setString(5, "Self");
            insertRecipientTxn.executeUpdate();

            conn.commit();
            request.setAttribute("success", "Transfer successful to " + recipient);
            request.getRequestDispatcher("transfer.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            try {
                Connection conn = DBConnection.getConnection();
                if (conn != null) conn.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }

            request.setAttribute("error", "Transfer failed. Please try again.");
            request.getRequestDispatcher("transfer.jsp").forward(request, response);
        }
    }
}