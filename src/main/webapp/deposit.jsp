<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Deposit via UPI</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f0f7ff;
            padding: 30px;
             box-sizing: border-box;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        form {
            width: 350px;
            margin: auto;
            background: white;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            border-radius: 8px;
          
        }
        input {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
             box-sizing: border-box;
        }
        button {
            width: 100%;
            padding: 10px;
            margin-top: 15px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            font-weight: bold;
        }
        .msg {
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
        }
        .success { color: green; }
        .error { color: red; }
        .back {
            display: block;
            width: 200px;
            margin: 20px auto;
            text-align: center;
            background: #007bff;
            color: white;
            padding: 10px;
            border-radius: 6px;
            text-decoration: none;
        }
        .btn:hover {
            background-color: #218838;
        }
        .back:hover{
         background-color: #0056b3;
        }
    </style>
</head>
<body>
    <h2>Deposit Funds via UPI</h2>

    <form action="DepositServlet" method="post">
        <input type="text" name="upi" placeholder="Your UPI ID" required>
        <input type="number" name="amount" placeholder="Enter Amount (₹)" required>
        <input type="text" name="reference" placeholder="UPI Reference ID" required>
        <button type="submit" class = "btn">Deposit</button>
    </form>

    <%
        String success = (String) request.getAttribute("success");
        String error = (String) request.getAttribute("error");
        if (success != null) {
    %>
        <p class="msg success"><%= success %></p>
    <%
        } else if (error != null) {
    %>
        <p class="msg error"><%= error %></p>
    <%
        }
    %>

    <a class="back" href="dashboard.jsp">&#8592; Back to Dashboard</a>
</body>
</html>