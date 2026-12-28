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

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Report a Scam - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap"
	rel="stylesheet">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Poppins', sans-serif;
	background: linear-gradient(135deg, #eef2ff, #f8fafc);
	min-height: 100vh;
}

.navbar {
	background: #111827;
	padding: 16px 0;
}

.navbar-brand {
	font-size: 25px;
	font-weight: 700;
	color: white !important;
}

.navbar-brand span {
	color: #38bdf8;
}

.nav-btn {
	background: #ef4444;
	color: white;
	border-radius: 8px;
	padding: 9px 20px;
	text-decoration: none;
	font-weight: 500;
}

.report-container {
	max-width: 750px;
	margin: 45px auto;
	padding: 40px;
	background: white;
	border-radius: 18px;
	box-shadow: 0 10px 35px rgba(0, 0, 0, 0.08);
}

.heading {
	text-align: center;
	margin-bottom: 30px;
}

.heading h2 {
	color: #111827;
	font-weight: 700;
}

.heading p {
	color: #64748b;
	font-size: 14px;
}

.form-label {
	font-weight: 600;
	color: #334155;
	margin-bottom: 8px;
}

.form-control, .form-select {
	padding: 12px;
	border-radius: 9px;
	border: 1px solid #cbd5e1;
}

.form-control:focus, .form-select:focus {
	border-color: #2563eb;
	box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.12);
}

textarea {
	resize: vertical;
}

.submit-btn {
	background: linear-gradient(135deg, #2563eb, #1d4ed8);
	color: white;
	border: none;
	padding: 14px;
	border-radius: 9px;
	font-size: 16px;
	font-weight: 600;
	transition: 0.3s;
}

.submit-btn:hover {
	background: #1e40af;
	transform: translateY(-2px);
}

.back-link {
	color: #2563eb;
	text-decoration: none;
	font-weight: 500;
}

.back-link:hover {
	text-decoration: underline;
}

@media ( max-width : 576px) {
	.report-container {
		margin: 25px 15px;
		padding: 25px 20px;
	}
}
</style>

</head>

<body>

	<!-- Navbar -->

	<nav class="navbar navbar-dark">

		<div class="container">

			<a class="navbar-brand" href="dashboard"> Scam<span>Shield</span>
			</a> <a href="logout" class="nav-btn">Logout</a>

		</div>

	</nav>

	<!-- Report Form -->

	<div class="container">

		<div class="report-container">

			<div class="heading">

				<h2>Report a Scam</h2>

				<p>Help protect others by reporting suspicious activities.</p>

			</div>

			<%
			String success = request.getParameter("success");
			String error = request.getParameter("error");

			if ("true".equals(success)) {
			%>

			<div class="alert alert-success">Scam Report Submitted
				Successfully!</div>

			<%
			} else if ("empty".equals(error)) {
			%>

			<div class="alert alert-warning">Please fill in all required
				fields.</div>

			<%
			} else if ("failed".equals(error)) {
			%>

			<div class="alert alert-danger">Failed to Submit Report. Please
				Try Again.</div>

			<%
			}
			%>

			<!-- Form -->

			<form action="report" method="post" id="reportForm">

				<!-- Scam Type -->

				<div class="mb-4">

					<label class="form-label">Scam Type *</label> <select
						name="scamType" id="scamType" class="form-select" required>

						<option value="">-- Select Scam Type --</option>

						<option value="Online Shopping Scam">Online Shopping Scam</option>

						<option value="UPI Payment Scam">UPI Payment Scam</option>

						<option value="Job Scam">Job Scam</option>

						<option value="Banking Scam">Banking Scam</option>

						<option value="OTP Scam">OTP Scam</option>

						<option value="Phishing / Fake Website">Phishing / Fake
							Website</option>

						<option value="Social Media Scam">Social Media Scam</option>

						<option value="Investment Scam">Investment Scam</option>

						<option value="Other">Other</option>

					</select>

				</div>

				<!-- Scam Title -->

				<div class="mb-4">

					<label class="form-label">Scam Title *</label> <input type="text"
						name="scamTitle" id="scamTitle" class="form-control"
						placeholder="Enter scam title" minlength="5" maxlength="150"
						required>

				</div>

				<!-- Scam Description -->

				<div class="mb-4">

					<label class="form-label">Scam Description *</label>

					<textarea name="scamDescription" id="scamDescription"
						class="form-control" rows="5" minlength="20" maxlength="2000"
						placeholder="Describe what happened..." required></textarea>

					<small class="text-muted"> Minimum 20 characters required.
					</small>

				</div>

				<!-- Scam Contact -->

				<div class="mb-4">

					<label class="form-label">Scam Contact Details</label> <input
						type="text" name="scamContact" id="scamContact"
						class="form-control" placeholder="Phone number / Email / UPI ID"
						maxlength="150">

				</div>

				<!-- Evidence URL -->

				<div class="mb-4">

					<label class="form-label">Evidence URL</label> <input type="url"
						name="evidenceUrl" id="evidenceUrl" class="form-control"
						placeholder="Enter screenshot or evidence link">

				</div>

				<!-- Submit Button -->

				<button type="submit" class="submit-btn w-100">Submit Scam
					Report</button>

			</form>

			<div class="text-center mt-4">

				<a href="dashboard" class="back-link"> ← Back to Dashboard </a>

			</div>

		</div>

	</div>

	<!-- JavaScript Validation -->

	<script>
		document
				.getElementById("reportForm")
				.addEventListener(
						"submit",
						function(event) {

							let scamType = document.getElementById("scamType").value;

							let scamTitle = document
									.getElementById("scamTitle").value.trim();

							let scamDescription = document
									.getElementById("scamDescription").value
									.trim();

							let evidenceUrl = document
									.getElementById("evidenceUrl").value.trim();

							if (scamType === "") {

								alert("Please select a Scam Type.");

								event.preventDefault();

								return;

							}

							if (scamTitle.length < 5) {

								alert("Scam Title must contain at least 5 characters.");

								event.preventDefault();

								return;

							}

							if (scamDescription.length < 20) {

								alert("Scam Description must contain at least 20 characters.");

								event.preventDefault();

								return;

							}

							if (evidenceUrl !== "") {

								try {

									new URL(evidenceUrl);

								} catch (error) {

									alert("Please enter a valid Evidence URL.");

									event.preventDefault();

									return;

								}

							}

						});
	</script>

</body>

</html>