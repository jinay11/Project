<%@page import="model.Appointment"%>
<%@page import="dao.AppointmentDAO"%>
<%@page import="model.Doctor"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
Doctor d = (Doctor) session.getAttribute("doctorData");
if (d == null) {
    response.sendRedirect("doctorLogin.jsp");
    return;
}

ArrayList<Appointment> apList = AppointmentDAO.getAllAppointments();
int totalAppointments = apList.size();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Dashboard</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css">

<style>
body {
    background-color: #eef2f7;
    font-family: 'Poppins', sans-serif;
}

.sidebar {
    height: 100vh;
    background: #0f172a;
    padding: 20px;
    color: #e2e8f0;
    position: fixed;
}

.sidebar a {
    color: #cbd5e1;
    display: block;
    padding: 10px 15px;
    border-radius: 6px;
    margin-bottom: 12px;
    text-decoration: none;
    font-size: 15px;
}

.sidebar a:hover {
    background: #1e293b;
    color: white;
}

.main {
    margin-left: 240px;
}

.card-box {
    border-radius: 15px;
    transition: 0.3s ease;
}

.card-box:hover {
    transform: translateY(-4px);
}

.table thead {
    background-color: #3b82f6;
    color: white;
}

.badge {
    font-size: 13px;
}
</style>

</head>
<body>

<div class="sidebar">
    <h3 class="mb-4"><i class="fa-solid fa-user-doctor"></i> Doctor</h3>

    <a href="#"><i class="fa-solid fa-gauge"></i> Dashboard</a>
    <a href="#"><i class="fa-solid fa-calendar-check"></i> Appointments</a>
    <a href="doctorProfile.jsp"><i class="fa-solid fa-user"></i> Profile</a>

    <a href="logout.jsp" class="btn btn-danger mt-4 w-100">
        <i class="fa-solid fa-right-from-bracket"></i> Logout
    </a>
</div>

<div class="main p-4">

    <!-- Header -->
    <div class="bg-primary text-white p-4 rounded mb-4 shadow-sm">
        <h2>Welcome, Dr. <%=d.getName()%></h2>
        <p>Email: <%=d.getEmail()%></p>
    </div>

    <!-- Stats -->
    <div class="row mb-4">
        <div class="col-md-4">
            <div class="card shadow-sm card-box p-4 bg-white">
                <h6 class="text-secondary">Total Appointments</h6>
                <h2 class="text-primary"><%= totalAppointments %></h2>
                <small>All-time</small>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm card-box p-4 bg-white">
                <h6 class="text-secondary">Upcoming Appointments</h6>
                <h2 class="text-success"> 
                    <%= (totalAppointments > 5 ? (totalAppointments - 3) : totalAppointments) %> 
                </h2>
                <small>Next few days</small>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow-sm card-box p-4 bg-white">
                <h6 class="text-secondary">Messages</h6>
                <h2 class="text-warning">7</h2>
                <small>Unread Notifications</small>
            </div>
        </div>
    </div>

    <!-- Recent Appointments Table -->
    <div class="card shadow-sm p-4 bg-white">
        <h4 class="mb-3">Recent Appointments</h4>

        <table class="table table-hover">
            <thead>
                <tr>
                    <th>Patient Name</th>
                    <th>Email</th>
                    <th>Date</th>
                    <th>Description</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>

                <%
                if (apList != null) {
                    int i = 0;
                    for (Appointment ap : apList) {
                        
                        // Logical Status for UI demo
                        String status = (i % 3 == 0) ? "Pending" : (i % 3 == 1) ? "Confirmed" : "Completed";
                        String color = status.equals("Pending") ? "warning"
                                      : status.equals("Confirmed") ? "success"
                                      : "primary";
                %>

                <tr>
                    <td><%= ap.getName() %></td>
                    <td><%= ap.getEmail() %></td>
                    <td><%= ap.getDate() %></td>
                    <td><%= ap.getDescription() %></td>
                    <td><span class="badge bg-<%= color %>"><%= status %></span></td>
                </tr>

                <%
                    i++;
                    }
                }
                %>

            </tbody>
        </table>
    </div>
</div>

</body>
</html>
