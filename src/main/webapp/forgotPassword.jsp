
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ScamShield | Forgot Password</title>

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

.container {
	width: 100%;
	max-width: 420px;
	background: white;
	padding: 40px 35px;
	border-radius: 18px;
	box-shadow: 0 15px 40px rgba(0, 0, 0, 0.3);
	text-align: center;
}

h1 {
	color: #087e83;
	margin-bottom: 20px;
}

h2 {
	color: #172b4d;
	margin-bottom: 15px;
}

p {
	color: #666;
	font-size: 15px;
	line-height: 1.6;
	margin-bottom: 25px;
}

.back-btn {
	display: inline-block;
	padding: 12px 25px;
	background: linear-gradient(135deg, #087e83, #075b75);
	color: white;
	text-decoration: none;
	border-radius: 8px;
	font-weight: 600;
}

.back-btn:hover {
	background: #06445c;
}

.footer {
	margin-top: 25px;
	color: #999;
	font-size: 12px;
}
</style>
</head>

<body>

	<div class="container">

		<h1>🛡 ScamShield</h1>

		<h2>Forgot Password?</h2>

		<p>Having trouble accessing your account? For security reasons,
			please contact the ScamShield administrator to reset your password.</p>

		<a href="login.jsp" class="back-btn"> Back to Login </a>

		<div class="footer">© 2026 ScamShield. All Rights Reserved.</div>

	</div>

</body>
</html>
