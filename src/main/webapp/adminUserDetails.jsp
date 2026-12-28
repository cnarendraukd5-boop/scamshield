
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.scamshield.model.User"%>
<%@ page import="java.text.SimpleDateFormat"%>

<%
String adminEmail = (String) session.getAttribute("adminEmail");

if (adminEmail == null) {
	response.sendRedirect("adminLogin.jsp");
	return;
}

User user = (User) request.getAttribute("user");

if (user == null) {
	response.sendRedirect("adminUsers");
	return;
}

String registrationDate = "Not available";

if (user.getCreatedAt() != null) {
	registrationDate = new SimpleDateFormat("dd-MM-yyyy HH:mm:ss").format(user.getCreatedAt());
}

String status = user.getAccountStatus();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ScamShield - User Details</title>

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
	text-align: center;
}

.details-card {
	max-width: 750px;
	margin: 40px auto;
	background: white;
	padding: 30px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.details-table th {
	width: 35%;
	background: #e9f1f5;
}

.details-table th, .details-table td {
	padding: 15px;
	border: 1px solid #dee2e6;
}

.btn-back {
	background: #087e83;
	color: white;
}

.btn-back:hover {
	background: #065f63;
	color: white;
}
</style>

</head>

<body>

	<div class="header">
		<h2>🛡 ScamShield - User Details</h2>
		<p>
			Welcome,
			<%=adminEmail%></p>
	</div>

	<div class="container">

		<div class="details-card">

			<h3 class="text-center mb-4">Registered User Information</h3>

			<table class="table details-table">

				<tr>
					<th>User ID</th>
					<td><%=user.getUserId()%></td>
				</tr>

				<tr>
					<th>Full Name</th>
					<td><%=user.getFullName()%></td>
				</tr>

				<tr>
					<th>Email Address</th>
					<td><%=user.getEmail()%></td>
				</tr>

				<tr>
					<th>Phone Number</th>
					<td><%=user.getPhone()%></td>
				</tr>

				<tr>
					<th>Account Status</th>
					<td>
						<%
						if ("Active".equalsIgnoreCase(status)) {
						%> <span class="badge bg-success">Active</span> <%
 } else {
 %> <span class="badge bg-danger"><%=status%></span> <%
 }
 %>
					</td>
				</tr>

				<tr>
					<th>Registration Date</th>
					<td><%=registrationDate%></td>
				</tr>

			</table>

			<!-- Activate / Deactivate User -->

			<div class="text-center mt-4">

				<%
				if ("Active".equalsIgnoreCase(status)) {
				%>

				<form action="updateUserStatus" method="post"
					style="display: inline;">

					<input type="hidden" name="userId" value="<%=user.getUserId()%>">

					<input type="hidden" name="action" value="deactivate">

					<button type="submit" class="btn btn-danger"
						onclick="return confirm('Are you sure you want to deactivate this user?');">
						Deactivate User</button>

				</form>

				<%
				} else {
				%>

				<form action="updateUserStatus" method="post"
					style="display: inline;">

					<input type="hidden" name="userId" value="<%=user.getUserId()%>">

					<input type="hidden" name="action" value="activate">

					<button type="submit" class="btn btn-success"
						onclick="return confirm('Are you sure you want to activate this user?');">
						Activate User</button>

				</form>

				<%
				}
				%>

			</div>

			<div class="text-center mt-4">

				<a href="adminUsers" class="btn btn-back"> Back to Users </a> <a
					href="adminLogout" class="btn btn-danger"> Logout </a>

			</div>

		</div>

	</div>

</body>
</html>