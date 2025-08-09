/*
 * package com.banking;
 * 
 * import java.io.IOException; import java.sql.*; import javax.servlet.*; import
 * javax.servlet.http.*; import com.banking.DBConnection;
 * 
 * public class DepositServlet extends HttpServlet { protected void
 * doPost(HttpServletRequest request, HttpServletResponse response) throws
 * ServletException, IOException {
 * 
 * HttpSession session = request.getSession(false); if (session == null ||
 * session.getAttribute("email") == null) { response.sendRedirect("login.jsp");
 * return; }
 * 
 * String email = (String) session.getAttribute("email"); double amount =
 * Double.parseDouble(request.getParameter("amount"));
 * 
 * try (Connection conn = DBConnection.getConnection()) {
 * 
 * // Update balance PreparedStatement ps = conn.prepareStatement(
 * "UPDATE users SET balance = balance + ? WHERE email = ?"); ps.setDouble(1,
 * amount); ps.setString(2, email); int updated = ps.executeUpdate();
 * 
 * if (updated > 0) { // Log the deposit transaction PreparedStatement log =
 * conn.prepareStatement(
 * "INSERT INTO transactions (email, type, amount) VALUES (?, ?, ?)");
 * log.setString(1, email); log.setString(2, "Deposit"); log.setDouble(3,
 * amount); log.executeUpdate();
 * 
 * request.setAttribute("success", "Deposit Successful!"); } else {
 * request.setAttribute("error", "Deposit failed. Please try again."); }
 * 
 * RequestDispatcher rd = request.getRequestDispatcher("deposit.jsp");
 * rd.forward(request, response);
 * 
 * } catch (Exception e) { e.printStackTrace();
 * response.sendRedirect("error.jsp"); } } }
 */

package com.banking;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class DepositServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("email");
        String upi = request.getParameter("upi");
        String reference = request.getParameter("reference");
        String amountStr = request.getParameter("amount");

        if (upi == null || reference == null || amountStr == null ||
            upi.isEmpty() || reference.isEmpty() || amountStr.isEmpty()) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("deposit.jsp").forward(request, response);
            return;
        }

        double amount = Double.parseDouble(amountStr);

        try (Connection conn = DBConnection.getConnection()) {

            // 1. Update user balance
            PreparedStatement ps = conn.prepareStatement("UPDATE users SET balance = balance + ? WHERE email = ?");
            ps.setDouble(1, amount);
            ps.setString(2, email);
            ps.executeUpdate();

            // 2. Insert into transactions
            PreparedStatement txn = conn.prepareStatement(
                "INSERT INTO transactions (email, type, amount, sender, recipient, date) VALUES (?, ?, ?, ?, ?, NOW())"
            );
            txn.setString(1, email);
            txn.setString(2, "Deposit");
            txn.setDouble(3, amount);
            txn.setString(4, upi);                 // sender = UPI address
            txn.setString(5, "Self (via UPI)");     // recipient = self
            txn.executeUpdate();

            request.setAttribute("success", "₹" + amount + " deposited successfully via UPI.");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Deposit failed. Please try again.");
        }

        request.getRequestDispatcher("deposit.jsp").forward(request, response);
    }
}