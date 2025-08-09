<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<%
    String name = (String) session.getAttribute("name");
    if (name == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef5ff;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 900px;
            margin: 50px auto;
            padding: 20px;
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .header h2 {
            color: #333;
        }
        .logout {
            text-decoration: none;
            background-color: #ff4d4d;
            color: white;
            padding: 8px 16px;
            border-radius: 5px;
            transition: background-color 0.3s;
        }
        .logout:hover {
            background-color: #cc0000;
        }
        .menu {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 40px;
        }
        .menu a {
            text-decoration: none;
            padding: 30px 20px;
            background-color: #007bff;
            color: white;
            text-align: center;
            border-radius: 10px;
            font-size: 16px;
            font-weight: bold;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            transition: transform 0.2s, background-color 0.3s;
        }
        .menu a:hover {
            background-color: #0056b3;
            transform: scale(1.05);
        }
    </style>
    <script>
    function showLogoutModal() {
        document.getElementById("logoutModal").style.display = "block";
    }

    function closeLogoutModal() {
        document.getElementById("logoutModal").style.display = "none";
    }

    function confirmLogout() {
        window.location.href = 'logout'; // redirect to your LogoutServlet
    }
</script>
</head>
<body>
<div class="container">
    <div class="header">
        <h2>Welcome, <%= name %> 👋</h2>
        <a class="logout" href="#" onclick="showLogoutModal()">Logout</a>
    </div>

    <div class="menu">
        <a href="deposit.jsp">➕ Deposit</a>
        <a href="withdraw.jsp">➖ Withdraw</a>
        <a href="transfer.jsp">🔁 Transfer</a>
        <a href="balance.jsp">💰 View Balance</a>
        <a href="transactions">📜 Transaction History</a>
        <a href="fd.jsp">🏦 Fixed Deposit</a>
    </div>
</div>
<!-- Custom Logout Confirmation Modal -->
<div id="logoutModal" style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(0,0,0,0.6); z-index:9999;">
    <div style="background:white; padding:20px; max-width:300px; position:absolute; top:50%; left:50%; transform:translate(-50%, -50%); border-radius:8px; text-align:center;">
        <h3>Confirm Logout</h3>
        <p>Are you sure you want to logout?</p>
        <button onclick="confirmLogout()" style="background:#dc3545; color:white; border:none; padding:10px 20px; margin-right:10px; border-radius:4px; cursor:pointer;">Yes</button>
        <button onclick="closeLogoutModal()" style="background:#28a745; color:white; border:none; padding:10px 20px; border-radius:4px; cursor:pointer;">Cancel</button>
    </div>
</div> 
</body>
</html>