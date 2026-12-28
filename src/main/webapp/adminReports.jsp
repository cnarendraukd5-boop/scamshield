<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.scamshield.model.ScamReport"%>

<%
String adminEmail = (String) session.getAttribute("adminEmail");

if (adminEmail == null) {
	response.sendRedirect("adminLogin.jsp");
	return;
}

List<ScamReport> reports = (List<ScamReport>) request.getAttribute("reports");

String searchText = (String) request.getAttribute("searchText");

String selectedScamType = request.getParameter("scamType");
String selectedStatus = request.getParameter("status");

if (searchText == null) {
	searchText = "";
}

if (selectedScamType == null) {
	selectedScamType = "";
}

if (selectedStatus == null) {
	selectedStatus = "";
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>ScamShield - Admin Reports</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background-color: #f4f7fb;
	font-family: Arial, sans-serif;
}

.navbar {
	background: linear-gradient(90deg, #071b33, #087e83);
}

.navbar-brand {
	color: white;
	font-weight: bold;
}

.admin-email {
	color: white;
	margin-right: 15px;
}

.container {
	margin-top: 35px;
}

.card {
	border: none;
	border-radius: 12px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
}

h2 {
	color: #123e59;
	font-weight: bold;
}

.table th {
	background-color: #123e59;
	color: white;
	white-space: nowrap;
}

.table td {
	vertical-align: middle;
}

.description {
	min-width: 200px;
	max-width: 300px;
}

.btn-approve {
	background-color: #198754;
	color: white;
}

.btn-reject {
	background-color: #dc3545;
	color: white;
}

.btn-approve:hover, .btn-reject:hover {
	color: white;
	opacity: 0.85;
}
</style>

</head>

<body>

	<!-- NAVBAR -->

	<nav class="navbar navbar-expand-lg">

		<div class="container-fluid">

			<span class="navbar-brand"> 🛡 ScamShield Admin </span>

			<div class="ms-auto">

				<span class="admin-email"> Admin: <%=adminEmail%>
				</span> <a href="adminLogout" class="btn btn-danger btn-sm"> Logout </a>

			</div>

		</div>

	</nav>


	<div class="container">

		<!-- PAGE HEADING -->

		<div class="d-flex justify-content-between align-items-center mb-4">

			<h2>All Scam Reports</h2>

			<button type="button" class="btn btn-primary"
				onclick="window.location.href='adminStatistics'">Back to
				Dashboard</button>

		</div>


		<div class="card p-4">

			<h5 class="mb-3">Search and Filter Reports</h5>


			<!-- SEARCH AND FILTER FORM -->

			<form action="adminReports" method="get">

				<div class="row g-3">

					<!-- SEARCH -->

					<div class="col-md-4">

						<label class="form-label"> Search Reports </label> <input
							type="text" name="search" class="form-control"
							placeholder="Search by report title" value="<%=searchText%>">

					</div>


					<!-- SCAM TYPE FILTER -->

					<div class="col-md-4">

						<label class="form-label"> Filter By Scam Type </label> <select
							name="scamType" class="form-select">

							<option value="">All Scam Types</option>

							<option value="UPI Payment Scam"
								<%=selectedScamType.equals("UPI Payment Scam") ? "selected" : ""%>>
								UPI Payment Scam</option>

							<option value="Online Shopping Scam"
								<%=selectedScamType.equals("Online Shopping Scam") ? "selected" : ""%>>
								Online Shopping Scam</option>

							<option value="Job Scam"
								<%=selectedScamType.equals("Job Scam") ? "selected" : ""%>>
								Job Scam</option>

							<option value="Banking Scam"
								<%=selectedScamType.equals("Banking Scam") ? "selected" : ""%>>
								Banking Scam</option>

							<option value="Phishing / Fake Website"
								<%=selectedScamType.equals("Phishing / Fake Website") ? "selected" : ""%>>
								Phishing / Fake Website</option>

							<option value="Social Media Scam"
								<%=selectedScamType.equals("Social Media Scam") ? "selected" : ""%>>
								Social Media Scam</option>

						</select>

					</div>


					<!-- STATUS FILTER -->

					<div class="col-md-4">

						<label class="form-label"> Filter By Status </label> <select
							name="status" class="form-select">

							<option value="">All Status</option>

							<option value="Pending"
								<%=selectedStatus.equals("Pending") ? "selected" : ""%>>
								Pending</option>

							<option value="Approved"
								<%=selectedStatus.equals("Approved") ? "selected" : ""%>>
								Approved</option>

							<option value="Rejected"
								<%=selectedStatus.equals("Rejected") ? "selected" : ""%>>
								Rejected</option>

						</select>

					</div>


					<!-- BUTTONS -->

					<div class="col-12">

						<button type="submit" class="btn btn-primary">Search /
							Filter</button>

						<a href="adminReports" class="btn btn-secondary"> Clear
							Filters </a>

					</div>

				</div>

			</form>

		</div>


		<!-- REPORTS TABLE -->

		<div class="card p-4 mt-4">

			<h5 class="mb-3">User Submitted Scam Reports</h5>

			<div class="table-responsive">

				<table class="table table-bordered table-hover">

					<thead>

						<tr>
							<th>Report ID</th>
							<th>User ID</th>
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
						%>

						<tr>

							<td><%=report.getReportId()%></td>

							<td><%=report.getUserId()%></td>

							<td><%=report.getScamType()%></td>

							<td><%=report.getScamTitle()%></td>

							<td class="description"><%=report.getScamDescription()%></td>

							<td><%=report.getScamContact()%></td>

							<td>
								<%
								if ("Pending".equalsIgnoreCase(status)) {
								%> <span
								class="badge bg-warning text-dark"> Pending </span> <%
 } else if ("Approved".equalsIgnoreCase(status)) {
 %>

								<span class="badge bg-success"> Approved </span> <%
 } else if ("Rejected".equalsIgnoreCase(status)) {
 %>

								<span class="badge bg-danger"> Rejected </span> <%
 }
 %>

							</td>

							<td>
								<%
								if ("Pending".equalsIgnoreCase(status)) {
								%> <!-- APPROVE BUTTON -->

								<form action="updateReportStatus" method="post" class="mb-2">

									<input type="hidden" name="reportId"
										value="<%=report.getReportId()%>"> <input
										type="hidden" name="statusId" value="2">

									<button type="submit" class="btn btn-approve btn-sm">

										Approve</button>

								</form> <!-- REJECT BUTTON -->

								<form action="updateReportStatus" method="post">

									<input type="hidden" name="reportId"
										value="<%=report.getReportId()%>"> <input
										type="hidden" name="statusId" value="3">

									<button type="submit" class="btn btn-reject btn-sm">

										Reject</button>

								</form> <%
 } else {
 %> <span class="text-muted"> Action Completed
							</span> <%
 }
 %>

							</td>

						</tr>

						<%
						}

						} else {
						%>

						<tr>

							<td colspan="8" class="text-center text-danger">No Scam
								Reports Found!</td>

						</tr>

						<%
						}
						%>

					</tbody>

				</table>

			</div>

		</div>

	</div>

</body>
</html>