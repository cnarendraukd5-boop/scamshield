<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.scamshield.model.User"%>

<%
User user = (User) request.getAttribute("user");

if (user == null) {
	response.sendRedirect("dashboard.jsp");
	return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(135deg, #071b33, #087e83);
	min-height: 100vh;
}

.profile-card {
	max-width: 550px;
	margin: 70px auto;
	padding: 35px;
	background: white;
	border-radius: 15px;
}

h2 {
	text-align: center;
	color: #087e83;
	margin-bottom: 30px;
}

label {
	font-weight: bold;
}

.btn-custom {
	background: #087e83;
	color: white;
}

.btn-custom:hover {
	background: #065e62;
	color: white;
}
</style>

</head>

<body>

	<div class="container">

		<div class="profile-card">

			<h2>My Profile</h2>

			<%
			if ("updated".equals(request.getParameter("success"))) {
			%>
			<div class="alert alert-success">Profile Updated Successfully!
			</div>
			<%
			}
			%>

			<div class="mb-3">
				<label>User ID</label>
				<p class="form-control"><%=user.getUserId()%></p>
			</div>

			<div class="mb-3">
				<label>Full Name</label>
				<p class="form-control"><%=user.getFullName()%></p>
			</div>

			<div class="mb-3">
				<label>Email</label>
				<p class="form-control"><%=user.getEmail()%></p>
			</div>

			<div class="mb-3">
				<label>Phone Number</label>
				<p class="form-control"><%=user.getPhone()%></p>
			</div>

			<div class="text-center">

				<a href="editProfile" class="btn btn-custom"> Edit Profile </a> <a
					href="changePassword.jsp" class="btn btn-warning"> Change
					Password </a> <a href="dashboard.jsp" class="btn btn-secondary">
					Back to Dashboard </a>

			</div>

		</div>

	</div>

</body>
</html>