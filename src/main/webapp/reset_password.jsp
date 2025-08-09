
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reset Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f7ff;
            padding: 20px;
        }
        .box {
            width: 400px;
            max-width: 90%;
            margin: 60px auto;
            padding: 25px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 0 12px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        input[type="password"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            box-sizing: border-box;
        }
        input[type="submit"] {
            width: 100%;
            padding: 10px;
            border: none;
            border-radius: 4px;
            background-color: #28a745;
            color: white;
            font-size: 16px;
        }
        .btn-link {
            display: block;
            width: 100%;
            padding: 10px;
            text-align: center;
            text-decoration: none;
            background-color: #007bff;
            color: white;
            border-radius: 4px;
            margin-top: 10px;
            box-sizing:border-box;
        }
        .message {
            text-align: center;
            margin-top: 10px;
        }
        .message p {
            color: red;
            margin: 0;
        }
         .btn-green:hover {
            background-color: #218838;
        }
        .btn-link:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <div class="box">
        <h2>Reset Your Password</h2>
        <% String success = (String) request.getAttribute("success");
   if (success != null) { %>
   <p style="color: green;"><%= success %></p>
<% } %>
        <form action="ResetPasswordServlet" method="post">
            <input type="password" name="newPassword" placeholder="Enter new password" required />
            <input type="password" name="confirmPassword" placeholder="Confirm new password" required />
            <input type="submit" class="btn-green" value="Reset Password" />
        </form>
        <a href="login.jsp" class="btn-link">⬅ Back to Login</a>

        <div class="message">
            <% String error = (String) request.getAttribute("error"); 
               if (error != null) { %>
               <p><%= error %></p>
            <% } %>
        </div>
    </div>
</body>
</html>