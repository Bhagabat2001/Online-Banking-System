package com.banking;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class ResetPasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");

        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (newPassword == null || confirmPassword == null || !newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("reset_password.jsp").forward(request, response);
            return;
        }

        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "UPDATE users SET password = ? WHERE email = ?"
            );
            ps.setString(1, newPassword);
            ps.setString(2, email);
            int rows = ps.executeUpdate();

            if (rows > 0) {
                session.removeAttribute("otp");
                request.setAttribute("success", "Password updated successfully. Please use your new password to log in.");
                request.getRequestDispatcher("reset_password.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Failed to update password.");
                request.getRequestDispatcher("reset_password.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error occurred. Try again.");
            request.getRequestDispatcher("reset_password.jsp").forward(request, response);
        }
    }
}