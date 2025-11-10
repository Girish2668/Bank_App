<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Bank Transfer</title>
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

.transfer-container {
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
input[type="password"],
input[type="number"] {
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

<div class="transfer-container">
  <h2> Transfer Money</h2>

  <form action="BankTransfer" method="post">
    <p>
      <label for="fromAcc">From Account:</label>
      <input type="text" id="fromAcc" name="fromAcc" required>
    </p>

    <p>
      <label for="pin">PIN:</label>
      <input type="password" id="pin" name="pin" required>
    </p>

    <p>
      <label for="toAcc">To Account:</label>
      <input type="text" id="toAcc" name="toAcc" required>
    </p>

    <p>
      <label for="amount">Amount:</label>
      <input type="number" id="amount" name="amount" required>
    </p>

    <p style="text-align:center;">
      <input type="submit" value="Transfer" class="btn">
    </p>
  </form>

  <p class="back-link">
    <a href="dashboard.jsp">Back to Dashboard</a>
  </p>
</div>

</body>
</html>
