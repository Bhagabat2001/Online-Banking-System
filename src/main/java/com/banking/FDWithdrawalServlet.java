package com.banking;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class FDWithdrawalServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("email");
        int fdId = Integer.parseInt(request.getParameter("fd_id"));  // Correct parameter name

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);  // Start transaction

            // Fetch FD details
            PreparedStatement fdStmt = conn.prepareStatement(
                "SELECT amount FROM fd_accounts WHERE id = ? AND email = ? AND status = 'active'"
            );
            fdStmt.setInt(1, fdId);
            fdStmt.setString(2, email);
            ResultSet rs = fdStmt.executeQuery();

            if (rs.next()) {
                double amount = rs.getDouble("amount");

                // Update user balance
                PreparedStatement updateBalance = conn.prepareStatement(
                    "UPDATE users SET balance = balance + ? WHERE email = ?"
                );
                updateBalance.setDouble(1, amount);
                updateBalance.setString(2, email);
                updateBalance.executeUpdate();

                // Update FD status
                PreparedStatement updateFD = conn.prepareStatement(
                    "UPDATE fd_accounts SET status = 'withdrawn' WHERE id = ?"
                );
                updateFD.setInt(1, fdId);
                updateFD.executeUpdate();

                conn.commit();
                request.setAttribute("success", "FD withdrawn successfully.");
            } else {
                request.setAttribute("error", "FD not found or already withdrawn.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error processing FD withdrawal.");
        }

        request.getRequestDispatcher("fd.jsp").forward(request, response);
    }
}