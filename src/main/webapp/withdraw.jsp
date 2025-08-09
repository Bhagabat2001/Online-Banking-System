<%@ page contentType="text/html;charset=UTF-8" language="java" session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Withdraw Money via UPI</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f7ff;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }

        .container {
            background-color: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            width: 340px;
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
            font-size: 22px;
            color: #222;
        }

        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 15px;
            border-radius: 5px;
            border: 1px solid #ccc;
             box-sizing: border-box;
        }

        input[type="submit"] {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 12px;
            width: 100%;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
             box-sizing: border-box;
        }

        input[type="submit"]:hover {
            background-color: #218838;
        }

        .btn {
            margin-top: 20px;
            background: #007bff;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
        }

        .btn:hover {
            background-color: #0056b3;
        }

        .message {
            margin-bottom: 15px;
            font-weight: bold;
        }
    </style>
</head>
<body>

    <div class="container">
        <h2>Withdraw Money via UPI</h2>

        <%
            String success = (String) request.getAttribute("success");
            String error = (String) request.getAttribute("error");
        %>

        <% if (success != null) { %>
            <p class="message" style="color: green;"><%= success %></p>
        <% } else if (error != null) { %>
            <p class="message" style="color: red;"><%= error %></p>
        <% } %>

        <form action="WithdrawServlet" method="post">
            <input type="text" name="upi" placeholder="Enter your UPI ID" required />
            <input type="number" name="amount" placeholder="Enter amount to withdraw" min="1" required />
            <input type="submit" value="Withdraw" />
        </form>
    </div>

    <!-- Back to Dashboard button outside the box -->
    <a href="dashboard.jsp" class="btn">⬅ Back to Dashboard</a>

</body>
</html>