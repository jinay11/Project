<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | Medi Care</title>
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">

<!-- Bootstrap CSS -->
<link href="css/bootstrap.min.css" rel="stylesheet">
<link href="css/bootstrap-icons.css" rel="stylesheet">
</head>
<body style="background: #e9f4ff;">

	<div class="container d-flex justify-content-center align-items-center"
		style="min-height: 100vh;">
		<div class="col-lg-4 col-md-6 col-sm-10">
			<div class="card shadow-lg p-4 rounded-4">
				<div class="text-center mb-4">
					<i class="bi bi-person-circle"
						style="font-size: 60px; color: #0d6efd;"></i>
					<h3 class="mt-2">User Login</h3>
				</div>

				<!-- Login Form -->
				<form action="RegisterServlet" method="post">
					<div class="mb-3">
						<label class="form-label">Email Address</label> <input
							type="email" name="email" class="form-control"
							placeholder="Enter email" required>
					</div>

					<div class="mb-3">
						<label class="form-label">Password</label> <input type="password"
							name="password" class="form-control" placeholder="Enter password"
							required>
					</div>

					<button type="submit" class="btn btn-primary w-100 py-2 rounded-3" name="action" value="login">Login</button>
				</form>

				<p class="text-center mt-3 mb-1">
					Don't have an account? <a href="register.jsp" class="text-primary">Register
						Now</a>
				</p>

				<p class="text-center">
					<a href="#" class="text-muted small">Forgot Password?</a>
				</p>
			</div>
		</div>
	</div>

	<!-- JS -->
	<script src="js/bootstrap.bundle.min.js"></script>
</body>
</html>
