<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Account</title>
<style>
body {
  font-family: Arial, sans-serif;
  background-color: #f2f2f2;
  text-align: center;
  margin: 0;
  padding: 0;
}

h2 {
  margin-top: 40px;
  font-size: 28px;
  font-weight: bold;
}

.form-container {
  background: #fff;
  display: inline-block;
  padding: 30px 40px;
  border-radius: 10px;
  box-shadow: 0 0 10px rgba(0,0,0,0.2);
  margin-top: 20px;
  text-align: left;
}

form p {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin: 12px 0;
}

label {
  flex: 1;
  font-weight: bold;
  margin-right: 10px;
}

input {
  flex: 2;
  padding: 6px;
  border: 1px solid #ccc;
  border-radius: 5px;
}

.btn {
  background-color: #333;
  color: #fff;
  padding: 8px 16px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
}

.btn:hover {
  background-color: #555;
}

.login-link {
  text-align: center;
  margin-top: 15px;
}

.login-link a {
  color: purple;
  text-decoration: none;
  font-weight: bold;
}

.login-link a:hover {
  text-decoration: underline;
}


</style>
</head>
<body>

<h2>Create Account</h2>

<div class="form-container">
  <form action="CreateAccount" method="post">

    <p><label for="accountNumber">Account Number:</label>
    <input type="text" id="accountNumber" name="accountNumber" required></p>

    <p><label for="accountHolderName">Name:</label>
    <input type="text" id="accountHolderName" name="accountHolderName" required></p>

    <p><label for="balance">Initial Balance:</label>
    <input type="number" id="balance" name="balance" required></p>

    <p><label for="accountType">Account Type:</label>
    <input type="text" id="accountType" name="accountType" required></p>

    <p><label for="ifscCode">IFSC:</label>
    <input type="text" id="ifscCode" name="ifscCode" required></p>

    <p><label for="branchName">Branch:</label>
    <input type="text" id="branchName" name="branchName"></p>

    <p><label for="address">Address:</label>
    <input type="text" id="address" name="address"></p>

    <p><label for="phone">Phone:</label>
    <input type="text" id="phone" name="phone"></p>

    <p><label for="email">Email:</label>
    <input type="email" id="email" name="email"></p>

    <p><label for="pin">PIN:</label>
    <input type="password" id="pin" name="pin" required></p>

    <p style="text-align:center;">
      <input type="submit" value="Create Account" class="btn">
    </p>

  </form>

  <p class="login-link">
    Already have account? <a href="login.jsp">Login</a>
  </p>
</div>

</body>
</html>
