package com.banking;

import java.io.IOException;
import java.util.Properties;
import java.util.Random;
import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import javax.servlet.*;
import javax.servlet.http.*;

public class ForgotPasswordServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String toEmail = request.getParameter("email");
        if (toEmail == null || toEmail.isEmpty()) {
            request.setAttribute("error", "Email is required.");
            request.getRequestDispatcher("forgot.jsp").forward(request, response);
            return;
        }

        // Generate 6-digit OTP
        String otp = String.valueOf(100000 + new Random().nextInt(900000));
        HttpSession session = request.getSession();
        session.setAttribute("otp", otp);
        session.setAttribute("email", toEmail);

        // Sender credentials
        final String fromEmail = "bhagabat0038@gmail.com"; // 🔁 Replace with your Gmail
        final String password = "blgr egdf vthu onau";     // 🔁 Replace with your App Password

        // Email properties
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");

        // Create mail session
        Session mailSession = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        });

        try {
            Message msg = new MimeMessage(mailSession);
            msg.setFrom(new InternetAddress(fromEmail));
            msg.setRecipient(Message.RecipientType.TO, new InternetAddress(toEmail));
            msg.setSubject("OTP for Password Reset - Online Banking System");
            msg.setText("Dear user,\n\nYour OTP for password reset is: " + otp + "\n\nThanks,\nBanking Team");

            Transport.send(msg);

            request.setAttribute("success", "OTP has been sent to your email.");
            request.getRequestDispatcher("verify_otp.jsp").forward(request, response);

        } catch (MessagingException e) {
            e.printStackTrace();
            request.setAttribute("error", "Failed to send email. Try again later.");
            request.getRequestDispatcher("forgot.jsp").forward(request, response);
        }
    }
}