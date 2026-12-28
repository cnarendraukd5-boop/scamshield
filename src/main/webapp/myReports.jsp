<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.scamshield.model.ScamReport"%>

<%
String userEmail = (String) session.getAttribute("userEmail");

if (userEmail == null) {
	response.sendRedirect("login.jsp");
	return;
}

List<ScamReport> reports = (List<ScamReport>) request.getAttribute("reports");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Reports - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
	rel="stylesheet">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Poppins', sans-serif;
	background: linear-gradient(135deg, #eef2ff, #f8fafc);
	min-height: 100vh;
}

/* Navbar */
.navbar {
	background: #111827;
	padding: 16px 0;
}

.navbar-brand {
	font-size: 25px;
	font-weight: 700;
	color: white !important;
}

.navbar-brand span {
	color: #38bdf8;
}

.nav-btn {
	background: #ef4444;
	color: white;
	text-decoration: none;
	padding: 9px 20px;
	border-radius: 8px;
}

/* Main Container */
.main-container {
	max-width: 1200px;
	margin: 45px auto;
	padding: 0 15px;
}

.table-container {
	background: white;
	padding: 35px;
	border-radius: 18px;
	box-shadow: 0 10px 35px rgba(0, 0, 0, 0.08);
}

/* Heading */
.page-heading {
	text-align: center;
	margin-bottom: 25px;
}

.page-heading h2 {
	font-weight: 700;
	color: #111827;
}

.page-heading p {
	color: #64748b;
	font-size: 14px;
}

/* User Information */
.user-info {
	background: #eff6ff;
	padding: 15px 20px;
	border-radius: 10px;
	margin-bottom: 25px;
	color: #1e40af;
}

/* Table */
.table {
	vertical-align: middle;
	margin-bottom: 0;
}

.table thead th {
	background: #1e40af;
	color: white;
	padding: 16px;
	white-space: nowrap;
	font-weight: 500;
}

.table tbody td {
	padding: 15px;
	color: #334155;
}

.table tbody tr:hover {
	background: #f1f5f9;
}

/* Status Badges */
.badge {
	padding: 8px 13px;
	border-radius: 20px;
	font-size: 12px;
}

.status-pending {
	background: #fef3c7;
	color: #92400e;
}

.status-approved {
	background: #dcfce7;
	color: #166534;
}

.status-rejected {
	background: #fee2e2;
	color: #991b1b;
}

.status-other {
	background: #e2e8f0;
	color: #334155;
}

/* Buttons */
.report-btn {
	background: #2563eb;
	color: white;
	border: none;
}

.report-btn:hover {
	background: #1d4ed8;
	color: white;
}

.dashboard-btn {
	background: #111827;
	color: white;
}

.dashboard-btn:hover {
	background: #374151;
	color: white;
}

/* Empty Message */
.empty-message {
	padding: 30px;
	color: #64748b;
}

/* Responsive */
@media ( max-width : 768px) {
	.table-container {
		padding: 20px 12px;
	}
	.page-heading h2 {
		font-size: 23px;
	}
}
</style>

</head>

<body>

	<!-- Navbar -->

	<nav class="navbar navbar-dark">

		<div class="container">

			<a class="navbar-brand" href="dashboard.jsp"> Scam<span>Shield</span>
			</a> <a href="logout" class="nav-btn"> Logout </a>

		</div>

	</nav>


	<!-- Main Content -->

	<div class="main-container">

		<div class="table-container">

			<div class="page-heading">

				<h2>My Scam Reports</h2>

				<p>Track and manage all your submitted scam reports.</p>

			</div>


			<!-- User Information -->

			<div class="user-info">

				Logged in as: <strong><%=userEmail%></strong>

			</div>


			<!-- Reports Table -->

			<div class="table-responsive">

				<table class="table table-bordered table-hover">

					<thead>

						<tr>

							<th>Report ID</th>

							<th>Scam Type</th>

							<th>Scam Title</th>

							<th>Description</th>

							<th>Contact</th>

							<th>Status</th>

							<th>Action</th>

						</tr>

					</thead>


					<tbody>

						<%
						if (reports != null && !reports.isEmpty()) {

							for (ScamReport report : reports) {

								String status = report.getStatusName();

								String statusClass = "status-other";

								if ("Pending".equalsIgnoreCase(status)) {
							statusClass = "status-pending";
								} else if ("Approved".equalsIgnoreCase(status)) {
							statusClass = "status-approved";
								} else if ("Rejected".equalsIgnoreCase(status)) {
							statusClass = "status-rejected";
								}
						%>

						<tr>

							<td><%=report.getReportId()%></td>

							<td><%=report.getScamType()%></td>

							<td><%=report.getScamTitle()%></td>

							<td><%=report.getScamDescription()%></td>

							<td><%=report.getScamContact()%></td>

							<td><span class="badge <%=statusClass%>"> <%=status%>
							</span></td>

							<td><a
								href="reportDetails?reportId=<%=report.getReportId()%>"
								class="btn btn-primary btn-sm"> View Details </a></td>
						</tr>

						<%
						}

						} else {
						%>

						<tr>

							<td colspan="7" class="text-center empty-message">No Scam
								Reports Found!</td>

						</tr>

						<%
						}
						%>

					</tbody>

				</table>

			</div>


			<!-- Action Buttons -->

			<div class="text-center mt-4">

				<a href="report.jsp" class="btn report-btn px-4 py-2"> + Report
					New Scam </a> <a href="${pageContext.request.contextPath}/dashboard"
					class="btn btn-primary"> ← Back to Dashboard </a>
			</div>

		</div>

	</div>

</body>

</html>