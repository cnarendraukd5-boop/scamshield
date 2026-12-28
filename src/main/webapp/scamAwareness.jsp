<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Scam Awareness - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: #f2f5fa;
}

.header {
	background: #0d6efd;
	color: white;
	padding: 25px;
	text-align: center;
}

.scam-card {
	border: none;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
	height: 100%;
	transition: 0.3s;
}

.scam-card:hover {
	transform: translateY(-5px);
}

.scam-icon {
	font-size: 35px;
}

.footer {
	background: #212529;
	color: white;
	text-align: center;
	padding: 15px;
	margin-top: 40px;
}
</style>
</head>

<body>

	<div class="header">
		<h1>ScamShield</h1>
		<h3>Online Scam Awareness</h3>
		<p>Learn to Identify Scams. Stay Safe Online.</p>
	</div>

	<div class="container mt-5">

		<h2 class="text-center mb-4">Common Types of Online Scams</h2>

		<div class="row g-4">

			<div class="col-md-4">
				<div class="card scam-card p-4">
					<div class="scam-icon">💳</div>
					<h5>UPI / Payment Scam</h5>
					<p>Fraudsters may send fake payment requests or ask you to scan
						QR codes to steal money.</p>
					<strong>Safety Tip:</strong>
					<p>Never enter your UPI PIN to receive money.</p>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card scam-card p-4">
					<div class="scam-icon">🛒</div>
					<h5>Online Shopping Scam</h5>
					<p>Fake shopping websites offer products at unusually low
						prices and may take your payment without delivering them.</p>
					<strong>Safety Tip:</strong>
					<p>Check website authenticity and seller reviews before paying.</p>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card scam-card p-4">
					<div class="scam-icon">💼</div>
					<h5>Job Fraud</h5>
					<p>Scammers promise high salaries and easy jobs but demand
						registration or training fees.</p>
					<strong>Safety Tip:</strong>
					<p>Do not pay money to unknown people for job offers.</p>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card scam-card p-4">
					<div class="scam-icon">🏦</div>
					<h5>Banking Scam</h5>
					<p>Fake messages may threaten to block your bank account unless
						you share personal details.</p>
					<strong>Safety Tip:</strong>
					<p>Never share OTP, PIN or banking passwords.</p>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card scam-card p-4">
					<div class="scam-icon">🌐</div>
					<h5>Phishing Scam</h5>
					<p>Fraudsters create fake websites or send links to steal login
						credentials.</p>
					<strong>Safety Tip:</strong>
					<p>Verify website addresses before entering personal
						information.</p>
				</div>
			</div>

			<div class="col-md-4">
				<div class="card scam-card p-4">
					<div class="scam-icon">📱</div>
					<h5>Social Media Scam</h5>
					<p>Fake profiles may contact users with fraudulent offers or
						suspicious links.</p>
					<strong>Safety Tip:</strong>
					<p>Verify profiles and never share confidential information.</p>
				</div>
			</div>

		</div>

		<div class="text-center mt-5">
			<a href="${pageContext.request.contextPath}/dashboard"> <a
				href="report.jsp" class="btn btn-danger">Report a Scam</a>
		</div>

	</div>

	<div class="footer">
		<p>© 2026 ScamShield | Stay Alert. Stay Safe.</p>
	</div>

	<div class="text-center mt-4 mb-4">
		<a href="${pageContext.request.contextPath}/dashboard"
			class="btn btn-primary"> ← Back to Dashboard </a>
	</div>

</body>
</html>