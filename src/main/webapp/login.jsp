
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ScamShield | Login</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', sans-serif;
}

body {
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	background: linear-gradient(135deg, #071b33, #123e59, #087e83);
	padding: 20px;
}

.login-container {
	width: 100%;
	max-width: 420px;
	background: #ffffff;
	padding: 40px 35px;
	border-radius: 18px;
	box-shadow: 0 15px 40px rgba(0, 0, 0, 0.3);
}

.logo {
	text-align: center;
	margin-bottom: 25px;
}

.logo h1 {
	color: #087e83;
	font-size: 32px;
	font-weight: 700;
}

.logo p {
	color: #777;
	margin-top: 8px;
	font-size: 14px;
}

h2 {
	text-align: center;
	color: #172b4d;
	margin-bottom: 25px;
}

.form-group {
	margin-bottom: 20px;
}

label {
	display: block;
	margin-bottom: 8px;
	color: #333;
	font-weight: 600;
}

input {
	width: 100%;
	padding: 13px;
	border: 1px solid #d5dce5;
	border-radius: 8px;
	font-size: 15px;
	outline: none;
	transition: 0.3s;
}

input:focus {
	border-color: #087e83;
	box-shadow: 0 0 5px rgba(8, 126, 131, 0.3);
}

.login-btn {
	width: 100%;
	padding: 14px;
	background: linear-gradient(135deg, #087e83, #075b75);
	border: none;
	border-radius: 8px;
	color: white;
	font-size: 17px;
	font-weight: 600;
	cursor: pointer;
	transition: 0.3s;
}

.login-btn:hover {
	background: linear-gradient(135deg, #075b75, #06445c);
	transform: translateY(-2px);
}

.forgot-link {
	text-align: right;
	margin-top: -10px;
	margin-bottom: 20px;
	font-size: 14px;
}

.forgot-link a {
	color: #087e83;
	font-weight: 600;
	text-decoration: none;
}

.forgot-link a:hover {
	text-decoration: underline;
}

.register-link {
	text-align: center;
	margin-top: 25px;
	color: #666;
	font-size: 14px;
}

.register-link a {
	color: #087e83;
	font-weight: 700;
	text-decoration: none;
}

.register-link a:hover {
	text-decoration: underline;
}

.admin-link {
	text-align: center;
	margin-top: 20px;
}

.admin-link a {
	display: inline-block;
	color: #087e83;
	font-weight: 700;
	text-decoration: none;
	padding: 10px 20px;
	border: 1px solid #087e83;
	border-radius: 8px;
	transition: 0.3s;
}

.admin-link a:hover {
	background: #087e83;
	color: white;
}

.message {
	padding: 11px;
	border-radius: 7px;
	margin-bottom: 18px;
	text-align: center;
	font-size: 14px;
}

.error {
	background: #ffe5e5;
	color: #c62828;
}

.success {
	background: #e1f5e8;
	color: #18763b;
}

.footer {
	text-align: center;
	margin-top: 25px;
	color: #999;
	font-size: 12px;
}
</style>

</head>

<body>

	<div class="login-container">

		<div class="logo">
			<h1>🛡 ScamShield</h1>
			<p>Stay Alert. Stay Safe. Stop Online Scams.</p>
		</div>

		<h2>Welcome Back!</h2>

		<%
		String error = request.getParameter("error");
		String logout = request.getParameter("logout");

		if ("invalid".equals(error)) {
		%>

		<div class="message error">Your account has been deactivated.
			Please contact the administrator.</div>

		<%
		}

		if ("success".equals(logout)) {
		%>

		<div class="message success">You have logged out successfully!</div>

		<%
		}
		%>

		<!-- Login Form -->
		<form action="login" method="post" id="loginForm">

			<div class="form-group">
				<label>Email Address</label> <input type="email" id="email"
					name="email" placeholder="Enter your email" maxlength="100"
					required>
			</div>

			<div class="form-group">
				<label>Password</label> <input type="password" id="password"
					name="password" placeholder="Enter your password" required>
			</div>

			<!-- Forgot Password Link -->
			<div class="forgot-link">
				<a href="forgotPassword.jsp">Forgot Password?</a>
			</div>

			<button type="submit" class="login-btn">Login to ScamShield
			</button>

		</form>

		<div class="register-link">
			Don't have an account? <a href="register.jsp">Create Account</a>
		</div>

		<div class="admin-link">
			<a href="adminLogin.jsp">🛡 Admin Login</a>
		</div>

		<div class="footer">© 2026 ScamShield. All Rights Reserved.</div>

	</div>

	<script>
		document.getElementById("loginForm").addEventListener("submit",
				function(event) {

					let email = document.getElementById("email").value.trim();
					let password = document.getElementById("password").value;

					if (email === "") {
						alert("Please enter your email address.");
						event.preventDefault();
						return;
					}

					if (password.trim() === "") {
						alert("Please enter your password.");
						event.preventDefault();
						return;
					}

					if (password.length < 8) {
						alert("Password must contain at least 8 characters.");
						event.preventDefault();
						return;
					}
				});
	</script>

</body>
</html>
