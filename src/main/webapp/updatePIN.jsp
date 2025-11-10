<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Update PIN</title>
<style>
    body {
        font-family: 'Poppins', sans-serif;
        background-color: #f2f2f2;
        height: 100vh;
        margin: 0;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    form {
        background-color: #ffffff;
        padding: 40px 50px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        width: 350px;
        text-align: center;
    }

    h2 {
        color: #007bff;
        margin-bottom: 25px;
        font-size: 24px;
    }
    input[type="text"],
    input[type="password"] {
        width: 90%;
        padding: 10px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 16px;
        transition: border-color 0.3s ease;
    }

    input[type="text"]:focus,
    input[type="password"]:focus {
        border-color: #007bff;
        outline: none;
    }

    input[type="submit"] {
        width: 100%;
        background-color: #007bff;
        color: white;
        padding: 10px;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }

    label {
        display: block;
        text-align: left;
        margin-bottom: 5px;
        font-weight: 500;
        color: #333;
    }

    .message {
        margin-top: 15px;
        font-weight: bold;
        color: green;
    }
    .error {
        color: red;
    }

</style>
</head>
<body>
<form action="updatePIN" method="post">
    <h2>Update PIN</h2>
    <input type="hidden" name="action" value="updatePin">

    <label>Account Number:</label>
    <input type="text" name="accountNumber" required><br>

    <label>New PIN:</label>
    <input type="password" name="newPin" required><br>

    <input type="submit" value="Update">

    <div class="message">
        <%= request.getAttribute("message") != null ? request.getAttribute("message") : "" %>
    </div>
    <p class="back-link">
    <a href="dashboard.jsp">⬅ Back to Dashboard</a>
  </p>
</form>
</body>
</html>