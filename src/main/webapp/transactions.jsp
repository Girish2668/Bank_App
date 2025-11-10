<%@ page import="java.util.List"%>
<%@ page import="dto.Transaction"%>
<html>
<head>
<title>Transaction History</title>
<style>
table {
	border-collapse: collapse;
	width: 80%;
	margin: 20px auto;
	box-shadow: 0 0 10px #aaa;
}

th, td {
	border: 1px solid #888;
	padding: 8px 12px;
	text-align: center;
}

th {
	background-color: #007BFF;
	color: white;
}

h2 {
	text-align: center;
}

a {
	display: block;
	text-align: center;
	margin-top: 20px;
}
</style>
</head>
<body>
	<h2>Transaction History</h2>
	<table>
		<tr>
			<th>ID</th>
			<th>Type</th>
			<th>Amount</th>
			<th>Date</th>
			<th>From</th>
			<th>To</th>
			<th>Description</th>
		</tr>

		<%
		List<Transaction> transactions = (List<Transaction>) request.getAttribute("transactions");
		if (transactions != null && !transactions.isEmpty()) {
			for (Transaction t : transactions) {
		%>
		<tr>
			<td><%=t.getTransactionId()%></td>
			<td><%=t.getTransactionType()%></td>
			<td><%=t.getAmount()%></td>
			<td><%=t.getTransactionDate()%></td>
			<td><%=t.getTransactionFrom()%></td>
			<td><%=t.getTransactionTo()%></td>
			<td><%=t.getTransactionDescription()%></td>
		</tr>
		<%
		}
		} else {
		%>
		<tr>
			<td colspan="7">No transactions found</td>
		</tr>
		<%
		}
		%>
	</table>

	<a href="dashboard.jsp">Back to Dashboard</a>
</body>
</html>
