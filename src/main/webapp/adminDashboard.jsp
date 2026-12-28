<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
String adminEmail = (String) session.getAttribute("adminEmail");

if (adminEmail == null) {
	response.sendRedirect("adminLogin.jsp");
	return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<title>Admin Dashboard - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f2f5fa;
	font-family: Arial, sans-serif;
}

.navbar {
	background: linear-gradient(135deg, #071b33, #087e83);
}

.dashboard-card {
	background: white;
	padding: 35px;
	margin-top: 50px;
	border-radius: 15px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

h2 {
	color: #087e83;
	font-weight: bold;
}

.action-btn {
	margin: 8px;
	padding: 12px 22px;
}
</style>

</head>

<body>

	<nav class="navbar navbar-dark">
		<div class="container">

			<a class="navbar-brand fw-bold" href="adminStatistics">
				ScamShield Admin </a> <a href="adminLogout" class="btn btn-danger">
				Logout </a>

		</div>
	</nav>

	<div class="container">

		<div class="dashboard-card text-center">

			<h2>Welcome to Admin Dashboard!</h2>

			<p class="mt-3">
				Welcome, <strong><%=adminEmail%></strong>
			</p>

			<hr>

			<h5 class="mb-4">Admin Management Options</h5>

			<a href="adminStatistics" class="btn btn-primary action-btn">
				Admin Statistics </a> <a href="adminReports"
				class="btn btn-success action-btn"> View All Scam Reports </a> <a
				href="adminUsers" class="btn btn-warning action-btn"> Manage
				Users </a> <a href="adminActivityLogs" class="btn btn-info action-btn">
				View Admin Activity Logs </a>

		</div>

	</div>

</body>
</html>