<%@page import="model.PatientModel"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
PatientModel user = (PatientModel) session.getAttribute("data");
if (user == null) {
	response.sendRedirect("login.jsp");
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(135deg, #c7d2fe, #dbeafe);
	min-height: 100vh;
}

.card {
	border-radius: 20px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.15);
	border: none;
}

.btn-save {
	background: #4f46e5;
	color: white;
	font-weight: bold;
	border-radius: 30px;
	padding: 10px 40px;
	transition: 0.3s;
}

.btn-save:hover {
	background: #3730a3;
}
</style>

</head>
<body>

	<div class="container py-5">
		<div class="row d-flex justify-content-center">
			<div class="col-md-6">

				<div class="card p-4">
					<h3 class="text-center fw-bold text-primary">Edit Profile</h3>
					<hr>

					<form action="RegisterServlet" method="post">
						<input type="hidden" name="action" value="update"> <input
							type="hidden" name="id" value="<%=user.getId()%>">

						<div class="mb-3">
							<label class="form-label fw-semibold">Full Name</label> <input
								type="text" class="form-control" name="name"
								value="<%=user.getName()%>" required>
						</div>

						<div class="mb-3">
							<label class="form-label fw-semibold">Email</label> <input
								type="email" class="form-control" name="email"
								value="<%=user.getEmail()%>" required>
						</div>

						<div class="mb-3">
							<label class="form-label fw-semibold">Phone</label> <input
								type="number" class="form-control" name="phone"
								value="<%=user.getPhone()%>" required>
						</div>

						

						<div class="text-center">
							<button type="submit" class="btn btn-save">Save Changes</button>
						</div>

					</form>
				</div>

			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>