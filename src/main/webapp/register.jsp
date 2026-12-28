
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ScamShield - User Registration</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f2f5fa;
}

.register-container {
	max-width: 500px;
	margin: 60px auto;
	padding: 30px;
	background: white;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

h2 {
	text-align: center;
	color: #153e75;
	margin-bottom: 25px;
}
</style>

</head>

<body>

	<div class="register-container">

		<h2>ScamShield Registration</h2>

		<%
		String success = request.getParameter("success");
		String error = request.getParameter("error");

		if ("true".equals(success)) {
		%>

		<div class="alert alert-success">Registration Successful! Please
			login.</div>

		<%
		} else if ("duplicate".equals(error)) {
		%>

		<div class="alert alert-warning">This email address is already
			registered. Please use another email.</div>

		<%
		} else if ("empty".equals(error)) {
		%>

		<div class="alert alert-danger">Please fill in all required
			fields.</div>

		<%
		} else if ("failed".equals(error)) {
		%>

		<div class="alert alert-danger">Registration Failed! Please try
			again.</div>

		<%
		}
		%>

		<form action="register" method="post" id="registerForm">

			<!-- Full Name -->
			<div class="mb-3">
				<label class="form-label">Full Name</label> <input type="text"
					name="fullName" id="fullName" class="form-control"
					placeholder="Enter your full name" pattern="[A-Za-z ]{3,50}"
					title="Name must contain 3 to 50 letters and spaces only"
					minlength="3" maxlength="50" required>
			</div>

			<!-- Email -->
			<div class="mb-3">
				<label class="form-label">Email</label> <input type="email"
					name="email" id="email" class="form-control"
					placeholder="Enter your email" maxlength="100" required>
			</div>

			<!-- Password -->
			<div class="mb-3">
				<label class="form-label">Password</label> <input type="password"
					name="password" id="password" class="form-control"
					placeholder="Create password" minlength="8" maxlength="64"
					title="Password must contain at least 8 characters" required>

				<small class="text-muted"> Password must contain at least 8
					characters. </small>
			</div>

			<!-- Phone Number -->
			<div class="mb-3">
				<label class="form-label">Phone Number</label> <input type="tel"
					name="phone" id="phone" class="form-control"
					placeholder="Enter 10-digit phone number" pattern="[0-9]{10}"
					maxlength="10" minlength="10"
					title="Enter a valid 10-digit phone number" required>
			</div>

			<!-- Register Button -->
			<button type="submit" class="btn btn-primary w-100">
				Register</button>

		</form>

		<p class="text-center mt-3">
			Already have an account? <a href="login.jsp">Login</a>
		</p>

	</div>

	<script>
		document.getElementById("registerForm").addEventListener(
				"submit",
				function(event) {

					let fullName = document.getElementById("fullName").value
							.trim();
					let email = document.getElementById("email").value.trim();
					let password = document.getElementById("password").value;
					let phone = document.getElementById("phone").value.trim();

					if (fullName.length < 3) {
						alert("Full name must contain at least 3 characters.");
						event.preventDefault();
						return;
					}

					if (email === "") {
						alert("Please enter your email.");
						event.preventDefault();
						return;
					}

					if (password.length < 8) {
						alert("Password must contain at least 8 characters.");
						event.preventDefault();
						return;
					}

					if (!/^[0-9]{10}$/.test(phone)) {
						alert("Please enter a valid 10-digit phone number.");
						event.preventDefault();
						return;
					}

				});
	</script>

</body>
</html>

