<%-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, javax.servlet.http.*, javax.servlet.*" %>
<%@ page session="true" %>
<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Fixed Deposit</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f0f7ff;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #333;
        }
        form {
            text-align: center;
            margin-bottom: 30px;
        }
        input, select {
            padding: 8px;
            margin: 5px;
            width: 200px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        button {
            padding: 10px 20px;
            background-color: #f0f7ff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        table {
            width: 95%;
            margin: auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            margin-top: 20px;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
            text-align: center;
        }
        .btn {
            text-align: center;
            display: block;
            margin-top: 30px;
            text-decoration: none;
            color: white;
            background: #28a745;
            padding: 10px;
            width: 200px;
            border-radius: 6px;
            margin-left: auto;
            margin-right: auto;
        }
        .success {
            color: green;
            text-align: center;
            font-weight: bold;
        }
        .error {
            color: red;
            text-align: center;
            font-weight: bold;
        }
        .withdraw-btn {
            background-color: #dc3545;
        }
    </style>
</head>
<body>
    <h2>Fixed Deposit</h2>

    <!-- Messages -->
    <%
        String success = (String) request.getAttribute("success");
        String error = (String) request.getAttribute("error");
        if (success != null) {
    %>
        <p class="success"><%= success %></p>
    <%
        } else if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <%
        }
    %>

    <!-- FD Creation Form -->
    <form action="FixedDepositServlet" method="post">
        <input type="number" name="amount" placeholder="Amount" required>
        <select name="duration" required>
            <option value="6">6 months (5% interest)</option>
            <option value="12">1 year (5% interest)</option>
            <option value="18">1.5 years (6.5% interest)</option>
            <option value="24">2 years (6.75% interest)</option>
            <option value="36">3 years (7% interest)</option>
        </select>
        <button type="submit">Create FD</button>
    </form>

    <!-- FD Table -->
    <%
        try {
            conn = com.banking.DBConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM fd_accounts WHERE email = ?");
            ps.setString(1, email);
            rs = ps.executeQuery();

            if (!rs.isBeforeFirst()) {
    %>
        <p class="error">No fixed deposits found.</p>
    <%
            } else {
    %>
        <table>
            <tr>
                <th>Amount</th>
                <th>Interest %</th>
                <th>Duration (months)</th>
                <th>Start Date</th>
                <th>Maturity Date</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <%
                while (rs.next()) {
                    int fdId = rs.getInt("id");
                    String status = rs.getString("status");
            %>
            <tr>
                <td>₹ <%= rs.getDouble("amount") %></td>
                <td><%= rs.getDouble("interest_rate") %></td>
                <td><%= rs.getInt("duration_months") %></td>
                <td><%= rs.getDate("start_date") %></td>
                <td><%= rs.getDate("maturity_date") %></td>
                <td><%= status %></td>
                <td>
                    <% if ("active".equalsIgnoreCase(status)) { %>
                        <form action="FDWithdrawalServlet" method="post" style="margin:0;">
                            <input type="hidden" name="fd_id" value="<%= fdId %>">
                            <button type="submit" class="withdraw-btn">Withdraw</button>
                        </form>
                    <% } else { %>
                        N/A
                    <% } %>
                </td>
            </tr>
            <%
                }
            %>
        </table>
    <%
            }
        } catch (Exception e) {
    %>
        <p class="error">Error loading fixed deposits.</p>
    <%
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception e) {}
            if (ps != null) try { ps.close(); } catch (Exception e) {}
            if (conn != null) try { conn.close(); } catch (Exception e) {}
        }
    %>

    <a class="btn" href="dashboard.jsp">&#8592; Back to Dashboard</a>
</body>
</html>  --%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, javax.servlet.http.*, javax.servlet.*" %>
<%@ page session="true" %>
<%
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Fixed Deposit</title>
    <style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f5;
        padding: 20px;
    }
    h2 {
        text-align: center;
        color: #333;
    }
    form {
        text-align: center;
        margin-bottom: 30px;
    }
    input, select {
        padding: 8px;
        margin: 5px;
        width: 200px;
        border-radius: 5px;
        border: 1px solid #ccc;
    }

    /* ✅ Create FD button (Green) */
    .btn-green {
        background-color: #28a745;
        color: white;
        padding: 10px 20px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }
    .btn-green:hover {
        background-color: #218838;
    }

    /* ✅ Withdraw button (Red) */
    .withdraw-btn {
        background-color: #ff4d4d;
        color: white;
        border: none;
        padding: 8px 12px;
        border-radius: 4px;
        cursor: pointer;
        font-weight: bold;
        transition: background-color 0.3s ease;
    }
    .withdraw-btn:hover {
        background-color: #c82333;
    }

    /* ✅ Back to Dashboard button (Blue) */
    .btn {
        display: block;
        width: 200px;
        margin: 30px auto;
        text-align: center;
        background-color: #007bff;
        color: white;
        padding: 10px;
        text-decoration: none;
        border-radius: 6px;
        transition: background-color 0.3s ease;
    }
    .btn:hover {
        background-color: #0056b3;
    }

    table {
        width: 95%;
        margin: auto;
        border-collapse: collapse;
        background: white;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
        margin-top: 20px;
    }
    th, td {
        padding: 10px;
        border: 1px solid #ccc;
        text-align: center;
    }
    .success {
        color: green;
        text-align: center;
        font-weight: bold;
    }
    .error {
        color: red;
        text-align: center;
        font-weight: bold;
    }
</style>
</head>
<body>
    <h2>Fixed Deposit</h2>

    <!-- Messages -->
    <%
        String success = (String) request.getAttribute("success");
        String error = (String) request.getAttribute("error");
        if (success != null) {
    %>
        <p class="success"><%= success %></p>
    <%
        } else if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <%
        }
    %>

    <!-- FD Creation Form -->
    <form action="FixedDepositServlet" method="post">
        <input type="number" name="amount" placeholder="Amount" required>
        <select name="duration" required>
            <option value="6">6 months (5% interest)</option>
            <option value="12">1 year (5% interest)</option>
            <option value="18">1.5 years (6.5% interest)</option>
            <option value="24">2 years (6.75% interest)</option>
            <option value="36">3 years (7% interest)</option>
        </select>
        <button type="submit" class="btn-green">Create FD</button>
    </form>

    <!-- FD Table -->
    <%
        try {
            conn = com.banking.DBConnection.getConnection();
            ps = conn.prepareStatement("SELECT * FROM fd_accounts WHERE email = ?");
            ps.setString(1, email);
            rs = ps.executeQuery();

            if (!rs.isBeforeFirst()) {
    %>
        <p class="error">No fixed deposits found.</p>
    <%
            } else {
    %>
        <table>
            <tr>
                <th>Amount</th>
                <th>Interest %</th>
                <th>Duration (months)</th>
                <th>Start Date</th>
                <th>Maturity Date</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <%
                while (rs.next()) {
                    int fdId = rs.getInt("id");
                    String status = rs.getString("status");
            %>
            <tr>
                <td>₹ <%= rs.getDouble("amount") %></td>
                <td><%= rs.getDouble("interest_rate") %></td>
                <td><%= rs.getInt("duration_months") %></td>
                <td><%= rs.getDate("start_date") %></td>
                <td><%= rs.getDate("maturity_date") %></td>
                <td><%= status %></td>
                <td>
                    <% if ("active".equalsIgnoreCase(status)) { %>
                        <form action="FDWithdrawalServlet" method="post" style="margin:0;">
                            <input type="hidden" name="fd_id" value="<%= fdId %>">
                            <button type="submit" class="withdraw-btn">Withdraw</button>
                        </form>
                    <% } else { %>
                        N/A
                    <% } %>
                </td>
            </tr>
            <%
                }
            %>
        </table>
    <%
            }
        } catch (Exception e) {
    %>
        <p class="error">Error loading fixed deposits.</p>
    <%
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception e) {}
            if (ps != null) try { ps.close(); } catch (Exception e) {}
            if (conn != null) try { conn.close(); } catch (Exception e) {}
        }
    %>

    <a class="btn" href="dashboard.jsp">&#8592; Back to Dashboard</a>
</body>
</html>