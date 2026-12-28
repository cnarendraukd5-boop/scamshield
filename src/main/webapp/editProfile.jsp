?variant="standard" title="editProfile.jsp – Complete Code" id="63821"}
```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.scamshield.model.User"%>

<%
User user = (User) request.getAttribute("user");

if (user == null) {
	response.sendRedirect("profile");
	return;
}

String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Edit Profile - ScamShield</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(135deg, #071b33, #123e59, #087e83);
	min-height: 100vh;
}

.edit-card {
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
		<div class="edit-card">

			<h2>Edit My Profile</h2>

			<%
			if ("empty".equals(error)) {
			%>
			<div class="alert alert-danger">Please fill in all fields.</div>
			<%
			} else if ("failed".equals(error)) {
			%>
			<div class="alert alert-danger">Profile update failed. Please
				try again.</div>
			<%
			}
			%>

			<form action="editProfile" method="post" id="editProfileForm">

				<div class="mb-3">
					<label>User ID</label> <input type="text" class="form-control"
						value="<%=user.getUserId()%>" readonly>
				</div>

				<div class="mb-3">
					<label>Full Name</label> <input type="text" name="fullName"
						id="fullName" class="form-control" value="<%=user.getFullName()%>"
						minlength="3" maxlength="50" pattern="[A-Za-z ]+"
						title="Name must contain only letters and spaces (3-50 characters)."
						required>
				</div>

				<div class="mb-3">
					<label>Email</label> <input type="email" class="form-control"
						value="<%=user.getEmail()%>" readonly>
				</div>

				<div class="mb-3">
					<label>Phone Number</label> <input type="tel" name="phone"
						id="phone" class="form-control" value="<%=user.getPhone()%>"
						pattern="[0-9]{10}" minlength="10" maxlength="10"
						title="Please enter exactly 10 digits." required>
				</div>

				<div class="text-center">
					<button type="submit" class="btn btn-custom">Update
						Profile</button>

					<a href="profile" class="btn btn-secondary">Cancel</a>
				</div>

			</form>

		</div>
	</div>

	<script>
		document
				.getElementById("editProfileForm")
				.addEventListener(
						"submit",
						function(event) {

							let fullName = document.getElementById("fullName").value
									.trim();
							let phone = document.getElementById("phone").value
									.trim();

							if (fullName.length < 3) {
								alert("Full Name must contain at least 3 characters.");
								event.preventDefault();
								return;
							}

							if (!/^[A-Za-z ]+$/.test(fullName)) {
								alert("Full Name must contain only letters and spaces.");
								event.preventDefault();
								return;
							}

							if (!/^[0-9]{10}$/.test(phone)) {
								alert("Phone Number must contain exactly 10 digits.");
								event.preventDefault();
								return;
							}
						});
	</script>

</body>
</html>

