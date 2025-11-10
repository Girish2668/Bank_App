<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dashboard</title>
<style >
body {
  font-family: "Segoe UI", Arial, sans-serif;
  background-color: #f3f4f6;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 100vh;
  margin: 0;
}

.dashboard-container {
  background-color: #fff;
  padding: 30px 40px;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  text-align: center;
  width: 320px;
}

h2 {
  font-size: 26px;
  margin-bottom: 25px;
  color: #222;
}

.dashboard-menu {
  list-style-type: none;
  padding: 0;
  margin: 0;
}

.dashboard-menu li {
  margin: 15px 0;
}

.dashboard-menu a {
  display: block;
  background-color: #007bff;
  color: white;
  padding: 10px 0;
  border-radius: 8px;
  text-decoration: none;
  font-weight: bold;
  transition: 0.3s ease;
}

.dashboard-menu a:hover {
  background-color: #0056b3;
  transform: translateY(-2px);
}

.logout-btn {
  background-color: #e63946 !important;
}

.logout-btn:hover {
  background-color: #c62828 !important;
}
</style>
</head>
<body>

<div class="dashboard-container">
  <h2>Welcome to Your Dashboard</h2>

  <ul class="dashboard-menu">
    <li><a href="account.jsp"> View Account</a></li>
    <li><a href="bankTransfer.jsp"> Transfer Money</a></li>
    <li><a href="checkBalannce.jsp"> Check Balance</a></li>
    <li><a href="DisplayTransaction"> View Transaction History</a></li>
    <li><a href="deposit.jsp"> Deposit</a></li>
    <li><a href="withdraw.jsp"> Withdraw</a></li>
    <li><a href="updatePIN.jsp"> Update PIN</a></li>
    <li><a href="updateAccountDetails.jsp"> Update Account Details</a></li>
    <li><a href="logout.jsp" class="logout-btn"> Logout</a></li>
  </ul>
</div>

</body>
</html>
