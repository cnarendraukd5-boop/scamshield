
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.scamshield.model.ScamReport"%>
<%@ page import="java.text.SimpleDateFormat"%>

<%
String userEmail = (String) session.getAttribute("userEmail");

if (userEmail == null) {
	response.sendRedirect("login.jsp");
	return;
}

ScamReport report = (ScamReport) request.getAttribute("report");

if (report == null) {
	response.sendRedirect("myReports");
	return;
}

String status = report.getStatusName();

String statusClass = "secondary";

if ("Pending".equalsIgnoreCase(status)) {
	statusClass = "warning";
} else if ("Approved".equalsIgnoreCase(status)) {
	statusClass = "success";
} else if ("Rejected".equalsIgnoreCase(status)) {
	statusClass = "danger";
}

// Format Report Date and Time
String reportedDate = "Not Available";

if (report.getReportedAt() != null) {
	SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy hh:mm a");

	reportedDate = sdf.format(report.getReportedAt());
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Report Details - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #eef2ff, #f8fafc);
	min-height: 100vh;
}

.navbar {
	background: #111827;
	padding: 16px;
}

.navbar-brand {
	color: white;
	font-size: 25px;
	font-weight: bold;
}

.navbar-brand span {
	color: #38bdf8;
}

.main-container {
	max-width: 850px;
	margin: 45px auto;
	padding: 15px;
}

.details-card {
	background: white;
	padding: 35px;
	border-radius: 15px;
	box-shadow: 0 10px 35px rgba(0, 0, 0, 0.08);
}

h2 {
	color: #111827;
	font-weight: bold;
	text-align: center;
	margin-bottom: 25px;
}

.detail-row {
	padding: 15px;
	border-bottom: 1px solid #e5e7eb;
}

.detail-label {
	font-weight: bold;
	color: #1e40af;
}

.detail-value {
	color: #334155;
	overflow-wrap: anywhere;
}

.status-badge {
	padding: 8px 16px;
	border-radius: 20px;
}

.back-btn {
	background: #111827;
	color: white;
}

.back-btn:hover {
	background: #374151;
	color: white;
}
</style>

</head>

<body>

	<nav class="navbar">

		<div class="container">

			<a class="navbar-brand" href="dashboard.jsp"> Scam<span>Shield</span>
			</a> <a href="logout" class="btn btn-danger"> Logout </a>

		</div>

	</nav>

	<div class="main-container">

		<div class="details-card">

			<h2>Individual Scam Report Details</h2>

			<!-- Report ID -->
			<div class="detail-row row">

				<div class="col-sm-4 detail-label">Report ID</div>

				<div class="col-sm-8 detail-value">
					<%=report.getReportId()%>
				</div>

			</div>

			<!-- Scam Type -->
			<div class="detail-row row">

				<div class="col-sm-4 detail-label">Scam Type</div>

				<div class="col-sm-8 detail-value">
					<%=report.getScamType()%>
				</div>

			</div>

			<!-- Scam Title -->
			<div class="detail-row row">

				<div class="col-sm-4 detail-label">Scam Title</div>

				<div class="col-sm-8 detail-value">
					<%=report.getScamTitle()%>
				</div>

			</div>

			<!-- Description -->
			<div class="detail-row row">

				<div class="col-sm-4 detail-label">Description</div>

				<div class="col-sm-8 detail-value">
					<%=report.getScamDescription()%>
				</div>

			</div>

			<!-- Contact -->
			<div class="detail-row row">

				<div class="col-sm-4 detail-label">Contact</div>

				<div class="col-sm-8 detail-value">
					<%=report.getScamContact()%>
				</div>

			</div>

			<!-- Evidence URL -->
			<div class="detail-row row">

				<div class="col-sm-4 detail-label">Evidence URL</div>

				<div class="col-sm-8 detail-value">

					<%
					if (report.getEvidenceUrl() != null && !report.getEvidenceUrl().trim().isEmpty()) {
					%>

					<a href="<%=report.getEvidenceUrl()%>" target="_blank"
						rel="noopener noreferrer"> View Evidence </a>

					<%
					} else {
					%>

					Not Provided

					<%
					}
					%>

				</div>

			</div>

			<div class="detail-row row">

				<div class="col-sm-4 detail-label">Reported Date & Time</div>

				<div class="col-sm-8 detail-value">
					<%=reportedDate%>
				</div>

			</div>

			<!-- Report Status -->
			<div class="detail-row row">

				<div class="col-sm-4 detail-label">Report Status</div>

				<div class="col-sm-8 detail-value">

					<span class="badge bg-<%=statusClass%> status-badge"> <%=status%>
					</span>

				</div>

			</div>

			<!-- Back Button -->
			<div class="text-center mt-4">

				<a href="myReports" class="btn back-btn px-4 py-2"> Back to My
					Reports </a>

			</div>

		</div>

	</div>

</body>

</html>

