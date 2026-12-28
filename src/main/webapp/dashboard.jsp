<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
String userEmail = (String) session.getAttribute("userEmail");

if (userEmail == null) {
	response.sendRedirect("login.jsp");
	return;
}

int totalReports = request.getAttribute("totalReports") != null ? (Integer) request.getAttribute("totalReports") : 0;

int pendingReports = request.getAttribute("pendingReports") != null ? (Integer) request.getAttribute("pendingReports")
		: 0;

int approvedReports = request.getAttribute("approvedReports") != null
		? (Integer) request.getAttribute("approvedReports")
		: 0;

int rejectedReports = request.getAttribute("rejectedReports") != null
		? (Integer) request.getAttribute("rejectedReports")
		: 0;
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<title>ScamShield Dashboard</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(135deg, #071b33, #123e59, #087e83);
	min-height: 100vh;
}

.navbar {
	background: #071b33;
}

.navbar-brand {
	color: white;
	font-weight: bold;
}

.dashboard-card {
	background: white;
	padding: 40px;
	border-radius: 15px;
	margin-top: 50px;
	text-align: center;
}

.dashboard-card h1 {
	color: #087e83;
	font-weight: bold;
}

.dashboard-card p {
	color: #555;
}

.stat-card {
	background: white;
	padding: 25px;
	border-radius: 12px;
	text-align: center;
	margin-top: 25px;
	box-shadow: 0 4px 10px rgba(0, 0, 0, 0.15);
}

.stat-card h2 {
	font-weight: bold;
	color: #087e83;
}

.stat-card h5 {
	color: #444;
}

.btn-custom {
	background: #087e83;
	color: white;
	margin: 8px;
	padding: 12px 25px;
}

.btn-custom:hover {
	background: #065e62;
	color: white;
}
</style>

</head>

<body>

	<!-- Navigation Bar -->

	<nav class="navbar navbar-expand-lg">

		<div class="container">

			<a class="navbar-brand" href="dashboard">ScamShield</a>

			<div>

				<a href="dashboard" class="btn btn-outline-light">Home</a> <a
					href="profile" class="btn btn-outline-light">My Profile</a> <a
					href="logout" class="btn btn-danger">Logout</a>

			</div>

		</div>

	</nav>


	<!-- Dashboard Content -->

	<div class="container">

		<div class="dashboard-card">

			<h1>Welcome to ScamShield!</h1>

			<p class="mt-3">Online Scam Reporting & Awareness Platform</p>

			<hr>

			<h5>
				Welcome,
				<%=userEmail%>
			</h5>

			<p>Stay Safe Online. Report Scams. Protect Others.</p>

		</div>


		<!-- Report Statistics -->

		<div class="row">

			<div class="col-md-3">

				<div class="stat-card">

					<h5>Total Reports</h5>

					<h2><%=totalReports%></h2>

				</div>

			</div>


			<div class="col-md-3">

				<div class="stat-card">

					<h5>Pending Reports</h5>

					<h2><%=pendingReports%></h2>

				</div>

			</div>


			<div class="col-md-3">

				<div class="stat-card">

					<h5>Approved Reports</h5>

					<h2><%=approvedReports%></h2>

				</div>

			</div>


			<div class="col-md-3">

				<div class="stat-card">

					<h5>Rejected Reports</h5>

					<h2><%=rejectedReports%></h2>

				</div>

			</div>

		</div>


		<!-- Quick Actions -->

		<div class="dashboard-card mt-4 mb-5">

			<h3>Quick Actions</h3>
			<div class="card shadow-sm p-4 mt-3">
				<h4>Scam Awareness</h4>

				<p>Learn how to identify online scams and protect yourself.</p>

				<a href="scamAwareness.jsp" class="btn btn-warning"> Learn About
					Scams </a>
			</div>

			<div class="mt-4">

				<a href="report.jsp" class="btn btn-custom"> Report a Scam </a> <a
					href="myReports" class="btn btn-custom"> View My Reports </a> <a
					href="profile" class="btn btn-custom"> My Profile </a>

			</div>

		</div>

	</div>

</body>
</html>