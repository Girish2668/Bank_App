<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Logout</title>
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

/* --- Logout Page Styling --- */
.logout-container {
  background-color: #fff;
  padding: 40px 50px;
  border-radius: 12px;
  box-shadow: 0 4px 15px rgba(0,0,0,0.1);
  text-align: center;
  width: 400px;
}

.logout-container h2 {
  color: #28a745;
  font-size: 24px;
  font-weight: bold;
  margin-bottom: 15px;
}

.logout-container p {
  color: #444;
  font-size: 16px;
  margin-bottom: 20px;
}

.back-link a {
  background-color: #007bff;
  color: white;
  text-decoration: none;
  padding: 10px 20px;
  border-radius: 6px;
  font-weight: bold;
  transition: 0.3s;
}

.back-link a:hover {
  background-color: #0056b3;
  transform: translateY(-2px);
}

</style>
</head>
<body>

<div class="logout-container">
  <h2>✅ You have been logged out successfully</h2>
  <p>Thank you for using our banking services.</p>

  <p class="back-link">
    <a href="index.jsp">🔐 Click here to Login Again</a>
  </p>
</div>
</body>
</html>
