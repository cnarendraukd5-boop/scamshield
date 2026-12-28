<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.scamshield.model.AdminActivityLog"%>

<%
String adminEmail = (String) session.getAttribute("adminEmail");

if (adminEmail == null) {
	response.sendRedirect("adminLogin.jsp");
	return;
}

List<AdminActivityLog> activities = (List<AdminActivityLog>) request.getAttribute("activities");

if (activities == null) {
	activities = new java.util.ArrayList<>();
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Admin Activity Logs - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background-color: #f4f7fb;
	font-family: Arial, sans-serif;
}

.header {
	background: linear-gradient(135deg, #071b33, #087e83);
	color: white;
	padding: 25px;
	border-radius: 10px;
}

.card {
	border: none;
	border-radius: 12px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.08);
}

.table thead {
	background-color: #123e59;
	color: white;
}

.table th, .table td {
	vertical-align: middle;
	padding: 12px;
}
</style>

</head>

<body>

	<div class="container mt-4 mb-5">

		<!-- Header -->

		<div class="header mb-4">

			<h2>ScamShield - Admin Activity Logs</h2>

			<p class="mb-0">
				Welcome,
				<%=adminEmail%>
			</p>

		</div>

		<!-- Back Button -->

		<a href="adminDashboard.jsp" class="btn btn-secondary mb-3"> ←
			Back to Dashboard </a>

		<!-- Activity Logs Card -->

		<div class="card p-4">

			<h3 class="mb-4">All Admin Activities</h3>

			<!-- Search and Filter -->

			<div class="row mb-3">

				<!-- Search Email -->

				<div class="col-md-4 mb-3">

					<label class="form-label fw-bold"> Search Admin Email </label> <input
						type="text" id="searchEmail" class="form-control"
						placeholder="Enter admin email" onkeyup="filterActivities()">

				</div>

				<!-- Filter Activity -->

				<div class="col-md-4 mb-3">

					<label class="form-label fw-bold"> Filter By Activity </label> <select
						id="activityFilter" class="form-select"
						onchange="filterActivities()">

						<option value="">All Activities</option>

						<option value="Admin Login">Admin Login</option>

						<option value="Admin Logout">Admin Logout</option>

						<option value="Report Approved">Report Approved</option>

						<option value="Report Rejected">Report Rejected</option>

						<option value="User Activated">User Activated</option>

						<option value="User Deactivated">User Deactivated</option>

					</select>

				</div>

				<!-- Clear Button -->

				<div class="col-md-4 mb-3">

					<label class="form-label fw-bold"> Clear Filters </label>

					<button type="button" class="btn btn-danger form-control"
						onclick="clearFilters()">Clear</button>

				</div>

			</div>

			<!-- Total Activities -->

			<h5 class="mb-3">

				Total Activities Found: <span id="totalCount"
					class="badge bg-primary"> <%=activities.size()%>
				</span>

			</h5>

			<!-- Activity Table -->

			<div class="table-responsive">

				<table class="table table-bordered table-hover" id="activityTable">

					<thead>

						<tr>

							<th>Activity ID</th>

							<th>Admin Email</th>

							<th>Activity</th>

							<th>Description</th>

							<th>Date & Time</th>

						</tr>

					</thead>

					<tbody>

						<%
						for (AdminActivityLog log : activities) {
						%>

						<tr>

							<td><%=log.getActivityId()%></td>

							<td class="email"><%=log.getAdminEmail()%></td>

							<td class="activity"><%=log.getActivity()%></td>

							<td><%=log.getDescription()%></td>

							<td><%=log.getActivityTime()%></td>

						</tr>

						<%
						}
						%>

					</tbody>

				</table>

			</div>

			<!-- No Results -->

			<div id="noResults" class="alert alert-warning text-center"
				style="display: none;">No activity records found!</div>

		</div>

	</div>

	<!-- JavaScript -->

	<script>
		function filterActivities() {

			let searchEmail = document.getElementById("searchEmail").value
					.toLowerCase();

			let activityFilter = document.getElementById("activityFilter").value
					.toLowerCase();

			let table = document.getElementById("activityTable");

			let rows = table.getElementsByTagName("tbody")[0]
					.getElementsByTagName("tr");

			let count = 0;

			for (let i = 0; i < rows.length; i++) {

				let email = rows[i].getElementsByClassName("email")[0].innerText
						.toLowerCase();

				let activity = rows[i].getElementsByClassName("activity")[0].innerText
						.toLowerCase();

				let emailMatch = email.includes(searchEmail);

				let activityMatch = activity.includes(activityFilter);

				if (emailMatch && activityMatch) {

					rows[i].style.display = "";

					count++;

				} else {

					rows[i].style.display = "none";

				}

			}

			document.getElementById("totalCount").innerText = count;

			document.getElementById("noResults").style.display = count === 0 ? "block"
					: "none";

		}

		function clearFilters() {

			document.getElementById("searchEmail").value = "";

			document.getElementById("activityFilter").value = "";

			filterActivities();

		}
	</script>

</body>
</html>