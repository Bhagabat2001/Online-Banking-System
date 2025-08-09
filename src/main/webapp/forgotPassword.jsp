<%-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            padding: 20px;
        }
        .container {
            max-width: 400px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-top: 100px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        input[type="email"] {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }
        button {
            width: 100%;
            padding: 10px;
            background-color: #007bff;
            color: white;
            border: none;
            margin-top: 20px;
            border-radius: 6px;
            cursor: pointer;
        }
        .message {
            text-align: center;
            color: red;
            margin-top: 10px;
        }
        a {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #007bff;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Forgot Password</h2>

        <form action="forgot-password" method="post">
            <label for="email">Enter your registered email</label>
            <input type="email" name="email" required placeholder="Enter your registered email" />
            <button type="submit">Send OTP</button>
        </form>

        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null) { %>
            <div class="message"><%= error %></div>
        <% } %>

        <a href="login.jsp">← Back to Login</a>
    </div>
</body>
</html>  --%>


<%-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            padding: 20px;
        }
        .container {
            max-width: 400px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-top: 100px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        input[type="email"] {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }
        button {
            width: 100%;
            padding: 10px;
            background-color: #007bff;
            color: white;
            border: none;
            margin-top: 20px;
            border-radius: 6px;
            cursor: pointer;
        }
        .message {
            text-align: center;
            color: red;
            margin-top: 10px;
        }
        a {
            display: block;
            text-align: center;
            margin-top: 15px;
            color: #007bff;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Forgot Password</h2>

        <form action="ForgotPasswordServlet" method="post">
            <label for="email">Enter your registered email</label>
            <input type="email" name="email" required placeholder="yourname@example.com" />
            <button type="submit">Send OTP</button>
        </form>

        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null) { %>
            <div class="message"><%= error %></div>
        <% } %>

        <a href="login.jsp">← Back to Login</a>
    </div>
</body>
</html> --%>

<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Forgot Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f7ff;
            padding: 20px;
        }
        .box {
            width: 400px;
            margin: 60px auto;
            padding: 25px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        input[type="email"], input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin-top: 12px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }
        input[type="submit"] {
            background-color: #007bff;
            color: white;
            font-weight: bold;
            cursor: pointer;
            border: none;
             box-sizing: border-box;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
        .message {
            text-align: center;
            margin-top: 10px;
            color: red;
        }
        .success {
            color: green;
        }
        a {
            text-decoration: none;
            color: #007bff;
            display: block;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="box">
        <h2>Forgot Password</h2>
        <form action="forgot-password" method="post">
            <input type="email" name="email" placeholder="Enter your registered email" required />
            <input type="submit" value="Send OTP" />
        </form>
        <a href="login.jsp">⬅ Back to Login</a>
        
        <% 
            String error = (String) request.getAttribute("error");
            String success = (String) request.getAttribute("success");
            if (error != null) {
        %>
            <div class="message"><%= error %></div>
        <% } else if (success != null) { %>
            <div class="message success"><%= success %></div>
        <% } %>
    </div>
</body>
</html>