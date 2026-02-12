<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register | Medi Care</title>
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">

<!-- Bootstrap CSS -->
<link href="css/bootstrap.min.css" rel="stylesheet">
<link href="css/bootstrap-icons.css" rel="stylesheet">
</head>
<body style="background: #e9f4ff;">

	<div class="container d-flex justify-content-center align-items-center"
		style="min-height: 100vh;">
		<div class="col-lg-5 col-md-7 col-sm-10">
			<div class="card shadow-lg p-4 rounded-4">
				<div class="text-center mb-3">
					<i class="bi bi-person-plus-fill"
						style="font-size: 60px; color: #0d6efd;"></i>
					<h3 class="mt-2">Create Account</h3>
				</div>

				<!-- Register Form -->
				<form action="RegisterServlet" method="post">
					<div class="mb-3">
						<label class="form-label">Full Name</label> <input type="text"
							name="name" class="form-control" placeholder="Enter full name"
							required>
					</div>

					<div class="mb-3">
						<label class="form-label">Email Address</label> <input
							type="email" name="email" class="form-control"
							placeholder="Enter email" required>
					</div>

					<div class="mb-3">
						<label class="form-label">Mobile Number</label> <input type="text"
							name="phone" class="form-control"
							placeholder="Enter mobile number" required>
					</div>

					<div class="mb-3">
						<label class="form-label">Create Password</label> <input
							type="password" name="password" class="form-control"
							placeholder="Enter password" required>
					</div>

					<div class="mb-3">
						<label class="form-label">Confirm Password</label> <input
							type="password" name="cpassword" class="form-control"
							placeholder="Re-enter password" required>
					</div>

					<button type="submit" class="btn btn-primary w-100 py-2 rounded-3" name="action" value="register">Register</button>
				</form>

				<p class="text-center mt-3">
					Already have an account? <a href="login.jsp" class="text-primary">Login
						Here</a>
				</p>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>
