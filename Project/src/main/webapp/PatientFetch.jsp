<%@page import="dao.LoginRegisterDao"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.PatientModel"%>
<%@page import="model.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
Admin admin = (Admin) session.getAttribute("adminData");

if (admin == null) {
	response.sendRedirect("adminLogin.jsp");
	return;
}

ArrayList<PatientModel> patient = LoginRegisterDao.getAllPatient();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient List</title>

<!-- Bootstrap -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background-color: #f8fafc;
}

.card {
	border-radius: 15px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
}

.heading {
	font-weight: bold;
	color: #0c4a6e;
}

table {
	border-radius: 12px !important;
	overflow: hidden;
}

thead {
	background: #0c4a6e;
	color: white;
}

.table-hover tbody tr:hover {
	background-color: #e2e8f0 !important;
}
</style>

</head>
<body>

	<div class="container py-5">

		<div class="row justify-content-center">
			<div class="col-lg-10">

				<div class="card p-4">
					<h2 class="heading text-center mb-4">Patient List</h2>

					<table class="table table-bordered table-hover">
						<thead>
							<tr class="text-center">
								<th>ID</th>
								<th>Name</th>
								<th>Email</th>
								<th>Phone</th>
								<th>Action</th>
							</tr>
						</thead>

						<tbody>
							<%
							for (PatientModel p : patient) {
							%>
							<tr class="text-center">
								<td><%=p.getId()%></td>
								<td><%=p.getName()%></td>
								<td><%=p.getEmail()%></td>
								<td><%=p.getPhone()%></td>
								
								 <!-- DELETE BUTTON -->
                                <td>
                                    <form action="DeletePatientController" method="post">
                                        <input type="hidden" name="id" value="<%=p.getId()%>">
                                        <button class="btn btn-danger btn-sm"
                                            onclick="return confirm('Are you sure you want to delete this patient?');">
                                            Delete
                                        </button>
                                    </form>
                                </td>
                                
							</tr>
							<%
							}
							%>
						</tbody>
					</table>

				</div>

			</div>
		</div>

	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
