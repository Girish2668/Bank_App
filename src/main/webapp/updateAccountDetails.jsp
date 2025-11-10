<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Update Account Details</title>
<style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;600&display=swap');

    body {
        font-family: 'Poppins', sans-serif;
        background: #f2f2f2;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh; /* Change to 100vh for perfect vertical centering */
        margin: 0;
    }

    .form-container {
        background-color: white;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
        width: 400px;
        text-align: left;
        animation: fadeIn 0.8s ease-in-out;
    }

    h2 {
        text-align: center;
        color: #0072ff;
        margin-bottom: 20px;
        font-weight: 600;
    }

    label {
        font-weight: 600;
        margin-bottom: 5px;
        display: block;
        color: #333;
    }

    input[type="text"],
    input[type="number"],
    input[type="email"],
    input[type="password"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 8px;
        outline: none;
        transition: border-color 0.3s;
        font-size: 14px;
        box-sizing: border-box;
    }

    input[type="text"]:focus,
    input[type="number"]:focus,
    input[type="email"]:focus,
    input[type="password"]:focus {
        border-color: #0072ff;
        box-shadow: 0 0 5px rgba(0, 114, 255, 0.5);
    }

    .btn-submit {
        background: #0072ff;
        color: white;
        font-weight: bold;
        border: none;
        padding: 12px 15px;
        border-radius: 8px;
        width: 100%;
        cursor: pointer;
        font-size: 16px;
        transition: background 0.3s ease;
    }

    .btn-submit:hover {
        background: #005ecb;
    }

    .message {
        text-align: center;
        color: green;
        margin-top: 15px;
        font-weight: bold;
        font-size: 14px;
    }

    .back-link {
        text-align: center;
        margin-top: 10px;
    }

    .back-link a {
        text-decoration: none;
        color: #0072ff;
        font-weight: 600;
        font-size: 14px;
    }

    .back-link a:hover {
        text-decoration: underline;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
<div class="form-container">
    <h2>Update Account Details</h2>
    <form action="updateAccountDetails" method="post">
        <input type="hidden" name="action" value="updateAccount">

        <label>Account Number</label>
        <input type="text" name="accountNumber" required>

        <label>Holder Name</label>
        <input type="text" name="accountHolderName">

        <label>Balance</label>
        <input type="number" step="0.01" name="balance">

        <label>Account Type</label>
        <input type="text" name="accountType">

        <label>IFSC Code</label>
        <input type="text" name="ifscCode">

        <label>Branch Name</label>
        <input type="text" name="branchName">

        <label>Address</label>
        <input type="text" name="address">

        <label>Phone</label>
        <input type="text" name="phone">

        <label>Email</label>
        <input type="email" name="email">

        <label>PIN</label>
        <input type="password" name="pin">

        <input type="submit" value="Update Account" class="btn-submit">
    </form>

    <p class="message">
        <%= request.getAttribute("message") != null ? request.getAttribute("message") : "" %>
    </p>
    <p class="back-link">
        <a href="dashboard.jsp">⬅ Back to Dashboard</a>
    </p>
</div>
</body>
</html>
