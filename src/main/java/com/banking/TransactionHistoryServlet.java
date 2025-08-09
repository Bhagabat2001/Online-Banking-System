package com.banking;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/TransactionHistoryServlet")
public class TransactionHistoryServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("email");
        ArrayList<Transaction> transactions = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM transactions WHERE email = ? ORDER BY date DESC"
            );
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String date = rs.getString("date");
                String type = rs.getString("type");
                double amount = rs.getDouble("amount");
                String sender = rs.getString("sender");
                String recipient = rs.getString("recipient");

                if (sender == null || sender.trim().isEmpty()) sender = "-";
                if (recipient == null || recipient.trim().isEmpty()) recipient = "-";

                transactions.add(new Transaction(date, type, amount, sender, recipient));
            }

            request.setAttribute("transactions", transactions);
            request.getRequestDispatcher("transactions.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Unable to fetch transactions.");
            request.getRequestDispatcher("transactions.jsp").forward(request, response);
        }
    }
}