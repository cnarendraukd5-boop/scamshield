<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Login - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f2f5fa;
}

.login-container {
	max-width: 450px;
	margin: 100px auto;
	background: white;
	padding: 35px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}
</style>
</head>

<body>

	<div class="container">

		<div class="login-container">

			<h2 class="text-center text-primary mb-4">ScamShield Admin</h2>

			<h5 class="text-center mb-4">Admin Login</h5>

			<%
			String error = request.getParameter("error");

			if ("invalid".equals(error)) {
			%>
			<div class="alert alert-danger">Invalid Admin Email or
				Password!</div>
			<%
			} else if ("failed".equals(error)) {
			%>
			<div class="alert alert-danger">Something went wrong. Please
				try again.</div>
			<%
			}
			%>

			<form action="adminLogin" method="post">

				<div class="mb-3">
					<label class="form-label">Admin Email</label> <input type="email"
						name="email" class="form-control" required>
				</div>

				<div class="mb-3">
					<label class="form-label">Password</label> <input type="password"
						name="password" class="form-control" required>
				</div>

				<button type="submit" class="btn btn-primary w-100">Login</button>

			</form>

			<div class="text-center mt-3">
				<a href="login.jsp" class="btn btn-outline-primary">Back to User
					Login</a>
			</div>

		</div>

	</div>


</body>
</html>