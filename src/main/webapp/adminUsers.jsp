<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.scamshield.model.User"%>

<%
String adminEmail = (String) session.getAttribute("adminEmail");

if (adminEmail == null) {
	response.sendRedirect("adminLogin.jsp");
	return;
}

List<User> users = (List<User>) request.getAttribute("users");

if (users == null) {
	response.sendRedirect("adminUsers");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Admin - Manage Users | ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f1f5f9;
	font-family: Arial, sans-serif;
}

.header {
	background: linear-gradient(135deg, #071b33, #087e83);
	color: white;
	padding: 25px;
}

.container-box {
	background: white;
	padding: 25px;
	margin-top: 35px;
	border-radius: 12px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.1);
}

h2 {
	color: #087e83;
}

/* Table Border Fix */
.user-table {
	width: 100%;
	border-collapse: collapse;
	border: 1px solid #999;
}

.user-table th, .user-table td {
	border: 1px solid #999 !important;
	padding: 12px;
	text-align: left;
	vertical-align: middle;
}

.user-table th {
	background-color: #212529;
	color: white;
}

.user-table tbody tr:nth-child(even) {
	background-color: #f2f2f2;
}

.user-table tbody tr:hover {
	background-color: #e2f0f0;
}
</style>

</head>

<body>

	<div class="header">

		<h2 class="text-white">ScamShield - Admin User Management</h2>

		<p>
			Welcome,
			<%=adminEmail%></p>

	</div>

	<div class="container container-box">

		<h2>All Registered Users</h2>

		<!-- Search Users -->

		<form action="adminUsers" method="get" class="row g-2 mb-4">

			<div class="col-md-8">

				<input type="text" name="keyword" class="form-control"
					placeholder="Search by name or email..."
					value="<%=request.getParameter("keyword") != null ? request.getParameter("keyword") : ""%>">

			</div>

			<div class="col-md-2">

				<button type="submit" class="btn btn-primary w-100">Search
				</button>

			</div>

			<div class="col-md-2">

				<a href="adminUsers" class="btn btn-secondary w-100"> Clear </a>

			</div>

		</form>

		<p>
			Total Users Found: <strong><%=users.size()%></strong>
		</p>

		<div class="table-responsive">

			<table class="user-table">

				<thead>

					<tr>
						<th>User ID</th>
						<th>Full Name</th>
						<th>Email</th>
						<th>Phone Number</th>
						<th>Account Status</th>
						<th>Action</th>
					</tr>

				</thead>

				<tbody>

					<%
					if (users.isEmpty()) {
					%>

					<tr>
						<td colspan="6" style="text-align: center;">No Registered
							Users Found.</td>
					</tr>

					<%
					} else {
					for (User user : users) {
					%>

					<tr>

						<td><%=user.getUserId()%></td>

						<td><%=user.getFullName()%></td>

						<td><%=user.getEmail()%></td>

						<td><%=user.getPhone()%></td>

						<td>
							<%
							if ("Active".equalsIgnoreCase(user.getAccountStatus())) {
							%> <span class="badge bg-success">Active</span>

							<%
							} else {
							%> <span class="badge bg-danger">Deactivated</span>

							<%
							}
							%>

						</td>

						<td><a href="adminUserDetails?id=<%=user.getUserId()%>"
							class="btn btn-info btn-sm"> View Details </a></td>

					</tr>

					<%
					}
					}
					%>

				</tbody>

			</table>

		</div>

		<br> <a href="adminDashboard.jsp" class="btn btn-secondary">
			Back to Admin Dashboard </a> <a href="adminLogout" class="btn btn-danger">
			Logout </a>

	</div>

</body>
</html>