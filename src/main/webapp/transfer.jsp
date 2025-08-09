
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Transfer Money</title>
    <style>
        body {
            font-family: Arial;
            background-color:#f0f7ff;
            text-align: center;
        }
        form {
            margin-top: 50px;
        }
        input, button {
            padding: 10px;
            margin: 8px;
            width: 250px;
            font-size: 16px;
        }
        .success {
            color: green;
        }
        .error {
            color: red;
        }
        .green-button {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 6px;
        }
        .green-button:hover {
            background-color: #218838;
        }
        .blue-button {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 6px;
        }
        .blue-button:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <h2>Transfer Money</h2>

    <% 
        String success = (String) request.getAttribute("success");
        String error = (String) request.getAttribute("error");
    %>

    <% if (success != null) { %>
        <p class="success"><%= success %></p>
    <% } else if (error != null) { %>
        <p class="error"><%= error %></p>
    <% } %>

    <form action="TransferServlet" method="post">
        <input type="email" name="recipient" placeholder="Recipient Email" required><br>
        <input type="number" name="amount" placeholder="Amount" min="1" required><br>
        <!-- Updated Transfer button -->
        <button type="submit" class="green-button">Transfer</button>
    </form>

    <form action="dashboard.jsp" method="get">
        <!-- Updated Back to Dashboard button -->
        <button type="submit" class="blue-button">⬅ Back to Dashboard</button>
    </form>
    
</body>
</html>