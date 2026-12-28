<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
String adminEmail = (String) session.getAttribute("adminEmail");

if (adminEmail == null) {
	response.sendRedirect("adminLogin.jsp");
	return;
}

int totalReports = (Integer) request.getAttribute("totalReports");
int pendingReports = (Integer) request.getAttribute("pendingReports");
int approvedReports = (Integer) request.getAttribute("approvedReports");
int rejectedReports = (Integer) request.getAttribute("rejectedReports");
int totalUsers = (Integer) request.getAttribute("totalUsers");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Statistics - ScamShield</title>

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

.stat-card {
	padding: 30px;
	border-radius: 15px;
	color: white;
	margin-bottom: 20px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.stat-card h2 {
	font-size: 38px;
	font-weight: bold;
}

.total {
	background: #0d6efd;
}

.users {
	background: #6f42c1;
}

.pending {
	background: #ffc107;
	color: #222;
}

.approved {
	background: #198754;
}

.rejected {
	background: #dc3545;
}

h2 {
	color: #087e83;
	font-weight: bold;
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

	<div class="container mt-5">

		<h2 class="text-center mb-4">Admin Statistics</h2>

		<p class="text-center">
			Welcome, <strong><%=adminEmail%></strong>
		</p>

		<div class="row mt-4">

			<div class="col-md-4">
				<div class="stat-card total text-center">
					<h5>Total Reports</h5>
					<h2><%=totalReports%></h2>
				</div>
			</div>

			<div class="col-md-4">
				<div class="stat-card users text-center">
					<h5>Total Registered Users</h5>
					<h2><%=totalUsers%></h2>
				</div>
			</div>

			<div class="col-md-4">
				<div class="stat-card pending text-center">
					<h5>Pending Reports</h5>
					<h2><%=pendingReports%></h2>
				</div>
			</div>

			<div class="col-md-6">
				<div class="stat-card approved text-center">
					<h5>Approved Reports</h5>
					<h2><%=approvedReports%></h2>
				</div>
			</div>

			<div class="col-md-6">
				<div class="stat-card rejected text-center">
					<h5>Rejected Reports</h5>
					<h2><%=rejectedReports%></h2>
				</div>
			</div>

		</div>

		<div class="text-center mt-3">

			<a href="adminDashboard.jsp" class="btn btn-primary"> ← Back to
				Admin Dashboard </a>

		</div>

	</div>

</body>
</html>