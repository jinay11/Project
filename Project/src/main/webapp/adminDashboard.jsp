<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="model.Admin"%>

<%
Admin admin = (Admin) session.getAttribute("adminData");
if (admin == null) {
	response.sendRedirect("adminLogin.jsp");
	return;
}
%>


<%
String msg = (String) session.getAttribute("msg");
if (msg != null) {
%>
<div id="msgBox"
	style="padding: 10px; background: #d4edda; color: #155724; border-radius: 5px; position: relative; margin-bottom: 15px;">

	<span><%=msg%></span>

	<!-- Close icon -->
	<span onclick="closeMsg()"
		style="position: absolute; right: 10px; top: 5px; cursor: pointer; font-weight: bold;">
		❌ </span>
</div>

<%
session.removeAttribute("msg");
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | MediCare</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css"
	rel="stylesheet">

<script>
	function closeMsg() {
		document.getElementById("msgBox").style.display = "none";
	}
</script>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
body {
	background: #f3f6fd;
}

.sidebar {
	width: 230px;
	height: 100vh;
	background: #0d6efd;
	position: fixed;
	color: white;
	padding: 20px 10px;
}

.sidebar a {
	color: white;
	display: block;
	padding: 12px 15px;
	margin: 6px 0;
	border-radius: 6px;
	text-decoration: none;
}

.sidebar a:hover {
	background: #0b5ed7;
}

.content {
	margin-left: 240px;
	padding: 30px;
}

.card-box {
	border-radius: 15px;
	padding: 25px;
	color: white;
}
</style>
</head>

<body>

	<!-- Sidebar -->
	<div class="sidebar">
		<h4 class="text-center mb-4">MediCare Admin</h4>

		<a href="adminDashboard.jsp"><i class="bi bi-speedometer2"></i>
			Dashboard</a> <a href="doctorFetch.jsp"><i class="bi bi-person-badge"></i>
			Doctors</a> <a href="PatientFetch.jsp"><i class="bi bi-people-fill"></i> Patients</a> <a
			href="appointmentFetch.jsp"><i class="bi bi-calendar-check"></i> Appointments</a> <a
			href="#"><i class="bi bi-graph-up-arrow"></i> Reports</a> <a
			href="logout.jsp" class="mt-4"><i class="bi bi-box-arrow-right"></i>
			Logout</a>
	</div>

	<!-- Main Content -->
	<div class="content">
		<h2>
			Welcome,
			<%=admin.getName()%>
			👋
		</h2>
		<p class="text-muted">Hospital Overview & Analytics</p>

		<!-- Stats Cards -->
		<div class="row mt-4">

			<div class="col-md-3">
				<div class="card shadow card-box" style="background: #0d6efd;">
					<h5>
						<i class="bi bi-person-badge"></i> Doctors
					</h5>
					<h2>${doctorCount}</h2>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card shadow card-box" style="background: #dc3545;">
					<h5>
						<i class="bi bi-people-fill"></i> Patients
					</h5>
					<h2>${patientCount}</h2>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card shadow card-box" style="background: #198754;">
					<h5>
						<i class="bi bi-calendar-check"></i> Appointments Today
					</h5>
					<h2>${todayAppointments}</h2>
				</div>
			</div>

			<div class="col-md-3">
				<div class="card shadow card-box"
					style="background: #ffc107; color: black;">
					<h5>
						<i class="bi bi-envelope-fill"></i> Messages
					</h5>
					<h2>${messageCount}</h2>
				</div>
			</div>

		</div>

		<!-- Graph Section -->
		<div class="row mt-5">

			<!-- Appointments Graph -->
			<div class="col-md-6">
				<div class="card shadow p-4">
					<h5 class="mb-3">Appointments (Last 7 Days)</h5>
					<canvas id="appointmentsChart"></canvas>
				</div>
			</div>

			<!-- Patients Growth Graph -->
			<div class="col-md-6">
				<div class="card shadow p-4">
					<h5 class="mb-3">Patients Growth</h5>
					<canvas id="patientsChart"></canvas>
				</div>
			</div>

		</div>

	</div>

	<!-- Chart.js Scripts -->
	<script>
		// Appointments Graph
		const appointmentsChart = new Chart(document
				.getElementById('appointmentsChart'), {
			type : 'line',
			data : {
				labels : [ 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun' ],
				datasets : [ {
					label : 'Appointments',
					data : [ 12, 18, 14, 20, 22, 17, 25 ],
					borderWidth : 3,
					borderColor : '#0d6efd',
					fill : false
				} ]
			}
		});

		// Patient Growth Graph
		const patientsChart = new Chart(document
				.getElementById('patientsChart'), {
			type : 'bar',
			data : {
				labels : [ 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun' ],
				datasets : [ {
					label : 'New Patients',
					data : [ 30, 45, 40, 55, 60, 75 ],
					backgroundColor : '#198754'
				} ]
			}
		});
	</script>

</body>
</html>
