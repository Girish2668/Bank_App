<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Check Balance</title>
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

.balance-container {
  background-color: #fff;
  padding: 35px 45px;
  border-radius: 12px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.1);
  width: 380px;
  text-align: center;
}

h2 {
  color: #333;
  font-size: 26px;
  margin-bottom: 25px;
}

form p {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin: 12px 0;
  text-align: left;
}

label {
  flex: 1;
  font-weight: bold;
  color: #444;
  margin-right: 10px;
}

input[type="text"],
input[type="password"] {
  flex: 2;
  padding: 6px;
  border: 1px solid #ccc;
  border-radius: 6px;
  font-size: 14px;
}

.btn {
  background-color: #007bff;
  color: white;
  padding: 8px 16px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
  font-weight: bold;
  transition: 0.3s;
}

.btn:hover {
  background-color: #0056b3;
  transform: translateY(-2px);
}

.balance-result {
  background-color: #e7f1ff;
  border: 1px solid #bcd3ff;
  border-radius: 8px;
  padding: 15px;
  margin-top: 20px;
  text-align: center;
}

.balance-result p {
  font-size: 16px;
  color: #333;
  margin-bottom: 8px;
}

.balance-result h3 {
  color: #007bff;
  font-size: 24px;
  font-weight: bold;
  margin: 0;
}

.back-link {
  margin-top: 20px;
}

.back-link a {
  text-decoration: none;
  color: #007bff;
  font-weight: bold;
}

.back-link a:hover {
  text-decoration: underline;
}
</style>
</head>
<body>

<div class="balance-container">
  <h2> Check Balance</h2>

  <form action="CheckBalance" method="post">
    <p>
      <label for="accountNumber">Account Number:</label>
      <input type="text" id="accountNumber" name="accountNumber" required>
    </p>

    <p>
      <label for="pin">PIN:</label>
      <input type="password" id="pin" name="pin" required>
    </p>

    <p style="text-align:center;">
      <input type="submit" value="Check Balance" class="btn">
    </p>
  </form>

  <% if (request.getAttribute("balance") != null) { %>
  <div class="balance-result">
    <p>Your Current Balance:</p>
    <h3>₹ <%= request.getAttribute("balance") %></h3>
  </div>
  <% } %>

  <p class="back-link">
    <a href="dashboard.jsp">⬅ Back to Dashboard</a>
  </p>
</div>

</body>
</html>
