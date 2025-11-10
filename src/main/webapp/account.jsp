<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dto.BankAccount" %>
<%
    BankAccount account = (BankAccount) session.getAttribute("account");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Account Details</title>
<style>
body {
  font-family: "Segoe UI", Arial, sans-serif;
  background-color: #f0f2f5;
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  margin: 0;
}

.account-container {
  background-color: #fff;
  padding: 40px 50px;
  border-radius: 12px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.1);
  width: 400px;
  text-align: left;
}

h2 {
  text-align: center;
  color: #333;
  font-size: 26px;
  font-weight: bold;
  margin-bottom: 25px;
}

.details-box p {
  margin: 10px 0;
  font-size: 16px;
  color: #333;
}

.details-box strong {
  color: #007bff;
}

.no-data {
  text-align: center;
  color: #777;
  font-size: 16px;
  margin-top: 20px;
}

.back-link {
  text-align: center;
  margin-top: 25px;
}

.back-link a {
  background-color: #007bff;
  color: white;
  text-decoration: none;
  padding: 8px 16px;
  border-radius: 6px;
  font-weight: bold;
  transition: 0.3s ease;
}

.back-link a:hover {
  background-color: #0056b3;
}

</style>
</head>
<body>

<div class="account-container">
  <h2>Account Details</h2>

  <% if (account != null) { %>
  <div class="details-box">
    <p><strong>Account Number:</strong> <%= account.getAccountNumber() %></p>
    <p><strong>Name:</strong> <%= account.getAccountHolderName() %></p>
    <p><strong>Balance:</strong> ₹<%= account.getBalance() %></p>
    <p><strong>Account Type:</strong> <%= account.getAccountType() %></p>
    <p><strong>IFSC Code:</strong> <%= account.getIfscCode() %></p>
    <p><strong>Branch:</strong> <%= account.getBranchName() %></p>
    <p><strong>Phone:</strong> <%= account.getPhone() %></p>
    <p><strong>Email:</strong> <%= account.getEmail() %></p>
    <p><strong>Address:</strong> <%= account.getAddress() %></p>
  </div>

  <% } else { %>
  <div class="no-data">
    <p>No account information available.</p>
  </div>
  <% } %>

  <p class="back-link">
    <a href="dashboard.jsp">⬅ Back to Dashboard</a>
  </p>
</div>

</body>
</html>
