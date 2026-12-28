<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
String userEmail = (String) session.getAttribute("userEmail");

if (userEmail == null) {
	response.sendRedirect("login.jsp");
	return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<title>Change Password - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(135deg, #071b33, #123e59, #087e83);
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	font-family: Arial, sans-serif;
}

.password-container {
	background: white;
	width: 450px;
	padding: 35px;
	border-radius: 15px;
	box-shadow: 0 5px 20px rgba(0, 0, 0, 0.3);
}

h2 {
	text-align: center;
	color: #087e83;
	margin-bottom: 25px;
}

.form-label {
	font-weight: bold;
}

.btn-change {
	background-color: #087e83;
	color: white;
	width: 100%;
}

.btn-change:hover {
	background-color: #065f63;
	color: white;
}

.button-group {
	display: flex;
	justify-content: space-between;
	gap: 10px;
	margin-top: 20px;
}
</style>

</head>

<body>

	<div class="password-container">

		<h2>Change Password</h2>

		<%
		String success = request.getParameter("success");

		if ("true".equals(success)) {
		%>
		<div class="alert alert-success">Password Changed Successfully!
		</div>
		<%
		}

		String error = request.getParameter("error");

		if ("empty".equals(error)) {
		%>
		<div class="alert alert-danger">Please fill all the fields.</div>
		<%
		} else if ("mismatch".equals(error)) {
		%>
		<div class="alert alert-danger">New Password and Confirm
			Password do not match.</div>
		<%
		} else if ("weak".equals(error)) {
		%>
		<div class="alert alert-danger">Password must contain at least 8
			characters.</div>
		<%
		} else if ("invalid".equals(error)) {
		%>
		<div class="alert alert-danger">Current Password is incorrect.</div>
		<%
		} else if ("failed".equals(error)) {
		%>
		<div class="alert alert-danger">Password change failed. Please
			try again.</div>
		<%
		}
		%>

		<form action="changePassword" method="post" id="changePasswordForm">

			<div class="mb-3">

				<label class="form-label">Current Password</label> <input
					type="password" name="currentPassword" id="currentPassword"
					class="form-control" placeholder="Enter Current Password" required>

			</div>

			<div class="mb-3">

				<label class="form-label">New Password</label> <input
					type="password" name="newPassword" id="newPassword"
					class="form-control" placeholder="Enter New Password" minlength="8"
					maxlength="64" required>

			</div>

			<div class="mb-3">

				<label class="form-label">Confirm New Password</label> <input
					type="password" name="confirmPassword" id="confirmPassword"
					class="form-control" placeholder="Confirm New Password"
					minlength="8" maxlength="64" required>

			</div>

			<button type="submit" class="btn btn-change">Change Password
			</button>

		</form>

		<div class="button-group">

			<a href="profile" class="btn btn-secondary"> Back to Profile </a> <a
				href="dashboard" class="btn btn-primary"> Dashboard </a> <a
				href="logout" class="btn btn-danger"> Logout </a>

		</div>

	</div>

	<script>
		document
				.getElementById("changePasswordForm")
				.addEventListener(
						"submit",
						function(event) {

							let currentPassword = document
									.getElementById("currentPassword").value;

							let newPassword = document
									.getElementById("newPassword").value;

							let confirmPassword = document
									.getElementById("confirmPassword").value;

							if (currentPassword.length === 0) {

								alert("Please enter your current password.");

								event.preventDefault();
								return;
							}

							if (newPassword.length < 8) {

								alert("New Password must contain at least 8 characters.");

								event.preventDefault();
								return;
							}

							if (newPassword !== confirmPassword) {

								alert("New Password and Confirm Password do not match.");

								event.preventDefault();
								return;
							}

						});
	</script>

</body>
</html>