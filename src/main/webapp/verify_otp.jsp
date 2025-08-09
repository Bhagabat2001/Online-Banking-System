 <%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Verify OTP</title>
    <style>
        body {
            font-family: Arial;
            background-color: #f0f7ff;
            padding: 20px;
        }
        .box {
            width: 400px;
            margin: 60px auto;
            padding: 20px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        input[type="text"], input[type="submit"], .btn, .btn-green {
            width: 100%;
            padding: 10px;
            margin-top: 10px;
            box-sizing: border-box;
        }
        .btn {
            background-color: #007bff;
            color: white;
            border: none;
            text-align: center;
            cursor: pointer;
            border-radius: 4px;
            text-decoration: none;
            margin-top: 10px;
        }
        .btn:hover {
            background-color: #0056b3;
        }
        .btn-green {
            background-color: #28a745; /* green */
            color: white;
            border: none;
            text-align: center;
            cursor: pointer;
            border-radius: 4px;
            text-decoration: none;
            margin-top: 30px;
        }
        .btn-green:hover {
            background-color: #218838;
        }
        h2 {
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="box">
        <h2>Enter OTP</h2>
        
        <form action="VerifyOtpServlet" method="post">
            <input type="text" name="otp" placeholder="Enter 6-digit OTP" required />
            <button type="submit" class="btn-green">Verify OTP</button>
        </form>

        <!-- Back to login as button -->
        <form action="login.jsp" method="get">
            <button type="submit" class="btn">⬅ Back to Login</button>
        </form>
    </div>
</body>
</html>