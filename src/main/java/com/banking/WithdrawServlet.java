package com.banking;

import java.io.IOException;
import java.sql.*;
import java.util.UUID;
import javax.servlet.*;
import javax.servlet.http.*;

public class WithdrawServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("email");
        String upi = request.getParameter("upi");
        String amountStr = request.getParameter("amount");

        if (upi == null || amountStr == null || upi.isEmpty() || amountStr.isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("withdraw.jsp").forward(request, response);
            return;
        }

        double amount = Double.parseDouble(amountStr);

        try (Connection conn = DBConnection.getConnection()) {
            // Check user balance
            PreparedStatement check = conn.prepareStatement("SELECT balance FROM users WHERE email = ?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();

            if (rs.next()) {
                double balance = rs.getDouble("balance");

                if (balance >= amount) {
                    // Deduct amount
                    PreparedStatement update = conn.prepareStatement(
                        "UPDATE users SET balance = balance - ? WHERE email = ?");
                    update.setDouble(1, amount);
                    update.setString(2, email);
                    update.executeUpdate();

                    // Simulate UPI reference ID
                    String referenceId = UUID.randomUUID().toString().substring(0, 12).toUpperCase();

                    // Log transaction
                    PreparedStatement log = conn.prepareStatement(
                        "INSERT INTO transactions (email, type, amount, sender, recipient, date) VALUES (?, ?, ?, ?, ?, NOW())");
                    log.setString(1, email);
                    log.setString(2, "Withdraw");
                    log.setDouble(3, amount);
                    log.setString(4, "Self");
                    log.setString(5, upi);
                    log.executeUpdate();

                    request.setAttribute("success", "₹" + amount + " withdrawn successfully via UPI.<br>Reference ID: " + referenceId);
                } else {
                    request.setAttribute("error", "Insufficient balance.");
                }
            } else {
                request.setAttribute("error", "User not found.");
            }

            request.getRequestDispatcher("withdraw.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Withdrawal failed. Please try again.");
            request.getRequestDispatcher("withdraw.jsp").forward(request, response);
        }
    }
}