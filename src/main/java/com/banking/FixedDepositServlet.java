package com.banking;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;
import javax.servlet.*;
import javax.servlet.http.*;

public class FixedDepositServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("email");
        double amount = Double.parseDouble(request.getParameter("amount"));
        int duration = Integer.parseInt(request.getParameter("duration"));

        double interestRate;
        if (duration <= 12) interestRate = 5.0;
        else if (duration <= 24) interestRate = 6.5;
        else interestRate = 7.0;

        LocalDate start = LocalDate.now();
        LocalDate maturity = start.plusMonths(duration);

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);

            // Check user's current balance
            PreparedStatement checkBalance = conn.prepareStatement("SELECT balance FROM users WHERE email = ?");
            checkBalance.setString(1, email);
            ResultSet rs = checkBalance.executeQuery();

            if (!rs.next() || rs.getDouble("balance") < amount) {
                request.setAttribute("error", "Insufficient account balance.");
                request.getRequestDispatcher("fd.jsp").forward(request, response);
                return;
            }

            // Deduct FD amount from user's balance
            PreparedStatement updateBalance = conn.prepareStatement("UPDATE users SET balance = balance - ? WHERE email = ?");
            updateBalance.setDouble(1, amount);
            updateBalance.setString(2, email);
            updateBalance.executeUpdate();

            // Insert FD record
            PreparedStatement insertFD = conn.prepareStatement(
                "INSERT INTO fd_accounts (email, amount, interest_rate, duration_months, start_date, maturity_date, status) VALUES (?, ?, ?, ?, ?, ?, 'active')"
            );
            insertFD.setString(1, email);
            insertFD.setDouble(2, amount);
            insertFD.setDouble(3, interestRate);
            insertFD.setInt(4, duration);
            insertFD.setDate(5, Date.valueOf(start));
            insertFD.setDate(6, Date.valueOf(maturity));
            insertFD.executeUpdate();

            conn.commit();
            request.setAttribute("success", "FD created successfully.");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to create FD.");
        }

        request.getRequestDispatcher("fd.jsp").forward(request, response);
    }
}