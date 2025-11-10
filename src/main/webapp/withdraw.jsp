<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Withdraw Money</title>
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f4f6f8;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}
.card {
    background-color: #fff;
    padding: 30px 40px;
    border-radius: 12px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
    width: 350px;
}
h2 { text-align: center; color: #333; margin-bottom: 25px; }
label { display: block; margin-bottom: 5px; font-weight: bold; color: #555; }
input[type="text"], input[type="number"] {
    width: 100%; padding: 10px 12px; margin-bottom: 20px;
    border: 1px solid #ccc; border-radius: 6px; font-size: 16px;
}
input[type="submit"] {
    width: 100%; padding: 12px; background-color: #f44336; 
    border: none; border-radius: 6px; color: #fff; font-size: 16px; cursor: pointer;
}
input[type="submit"]:hover { background-color: #d32f2f; }
.back-link { text-align: center; margin-top: 15px; }
.back-link a { text-decoration: none; color: #555; }
.back-link a:hover { color: #000; }
.message { text-align: center; font-weight: bold; margin-bottom: 15px; }
.success { color: green; }
.failed { color: red; }
.invalid { color: orange; }
</style>
</head>
<body>
<div class="card">
<h2>Withdraw Money</h2>

<% String status = request.getParameter("status"); %>
<% if ("success".equals(status)) { %>
    <p class="message success">Withdrawal successful!</p>
<% } else if ("failed".equals(status)) { %>
    <p class="message failed">Withdrawal failed! Insufficient balance or account not found.</p>
<% } else if ("invalid".equals(status)) { %>
    <p class="message invalid">Invalid input! Please enter numeric values.</p>
<% } %>

<form action="withdraw" method="post">
    <label>Account Number:</label>
    <input type="text" name="accountNumber" required>
    <label>Amount:</label>
    <input type="number" step="0.01" name="amount" required>
    <input type="submit" value="Withdraw">
</form>

<p class="back-link">
    <a href="dashboard.jsp">⬅ Back to Dashboard</a>
</p>
</div>
</body>
</html>
