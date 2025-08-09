package com.banking;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false); // Avoid creating a new session
        if (session != null) {
            session.invalidate(); // End session
        }

        // Redirect to home.jsp instead of login.jsp
        response.sendRedirect("login.jsp");
    }
}