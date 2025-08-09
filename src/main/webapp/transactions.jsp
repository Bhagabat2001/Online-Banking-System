
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.banking.Transaction" %>
<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Transaction> transactions = (List<Transaction>) request.getAttribute("transactions");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Transaction History</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f7ff;
            padding: 20px;
        }
        .container {
            width: 90%;
            max-width: 1000px;
            margin: 40px auto;
            background-color: #fff;
            padding: 20px 30px;
            border-radius: 8px;
            box-shadow: 0 0 12px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
        }
        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }
       th {
            background-color: #007bff;
            color: white;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        .message {
            text-align: center;
            margin: 20px 0;
            color: red;
        }
        .btn {
            display: block;
            width: 220px;
            margin: 25px auto 0;
            text-align: center;
            background: #007bff;
            color: white;
            padding: 10px;
            border-radius: 6px;
            text-decoration: none;
        }
         .btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Your Transaction History</h2>

    <% if (error != null) { %>
        <div class="message"><%= error %></div>
    <% } else if (transactions == null || transactions.isEmpty()) { %>
        <div class="message">No transactions found.</div>
    <% } else { %>
        <table>
            <tr>
                <th>Date</th>
                <th>Type</th>
                <th>Amount</th>
                <th>Sender</th>
                <th>Recipient</th>
            </tr>
            <% for (Transaction txn : transactions) { %>
            <tr>
                <td><%= txn.getDate() %></td>
                <td><%= txn.getType() %></td>
                <td>₹ <%= txn.getAmount() %></td>
                <td><%= txn.getSender() %></td>
                <td><%= txn.getRecipient() %></td>
            </tr>
            <% } %>
        </table>
    <% } %>

    <a class="btn" href="dashboard.jsp">⬅ Back to Dashboard</a>
</div>
</body>
</html>