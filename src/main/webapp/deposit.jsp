<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Deposit Money</title>
<style>
    /* General body styling */
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f6f8;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    /* Card container */
    .card {
        background-color: #fff;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        width: 350px;
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }

    /* Labels and input fields */
    label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
        color: #555;
    }

    input[type="text"],
    input[type="number"] {
        width: 100%;
        padding: 10px 12px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 16px;
        box-sizing: border-box;
    }

    /* Submit button */
    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background-color: #4CAF50;
        border: none;
        border-radius: 6px;
        color: #fff;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #45a049;
    }

    /* Back link styling */
    .back-link {
        text-align: center;
        margin-top: 15px;
    }

    .back-link a {
        text-decoration: none;
        color: #555;
        font-size: 14px;
        transition: color 0.3s ease;
    }

    .back-link a:hover {
        color: #000;
    }
</style>
</head>
<body>
    <div class="card">
        <h2>Deposit Money</h2>
        <form action="deposit" method="post">
            <input type="hidden" name="action" value="deposit">
            <label>Account Number:</label>
            <input type="text" name="accountNumber" required>
            <label>Amount:</label>
            <input type="number" step="0.01" name="amount" required>
            <input type="submit" value="Deposit">
        </form>
        <p class="back-link">
            <a href="dashboard.jsp">⬅ Back to Dashboard</a>
        </p>
    </div>
</body>
</html>
