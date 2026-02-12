<%@page import="dao.AppointmentDAO"%>
<%@page import="model.Appointment"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
ArrayList<Appointment> appointments = AppointmentDAO.getAllAppointments();

// Success message
String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>All Appointments</title>

<!-- Bootstrap 5 CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: #f5f7fa;
    }
    .table-wrapper {
        background: #fff;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }
    h1 {
        font-weight: 600;
    }
</style>

</head>
<body>

<div class="container mt-5">

    <!-- Success Alert -->
    <% if ("deleted".equals(msg)) { %>
        <div id="alertBox" class="alert alert-danger text-center">
            Appointment deleted successfully!
        </div>
    <% } %>

    <div class="d-flex justify-content-between align-items-center mb-4">
        <h1 class="text-primary">📋 Appointment List</h1>
        <a href="adminDashboard.jsp" class="btn btn-dark">⬅ Back</a>
    </div>

    <div class="table-wrapper">
        <table class="table table-hover table-bordered align-middle text-center">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Department</th>
                    <th>Description</th>
                    <th>Date</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
                <%
                if (appointments != null && !appointments.isEmpty()) {
                    for (Appointment ap : appointments) {
                %>
                <tr>
                    <td><%= ap.getId() %></td>
                    <td><%= ap.getName() %></td>
                    <td><%= ap.getEmail() %></td>
                    <td><%= ap.getPhone() %></td>
                    <td><%= ap.getDoctor() %></td>
                    <td><%= ap.getDescription() %></td>
                    <td><%= ap.getDate() %></td>

                    <!-- Delete Button -->
                    <td>
                        <form action="DeleteAppointmentController" method="post">
                            <input type="hidden" name="id" value="<%= ap.getId() %>">
                            <button class="btn btn-danger btn-sm"
                                onclick="return confirm('Are you sure you want to delete this appointment?');">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>

                <% } } else { %>

                <tr>
                    <td colspan="8" class="text-center text-muted py-3">
                        No appointments found.
                    </td>
                </tr>

                <% } %>
            </tbody>
        </table>
    </div>
</div>

<script>
    // Auto hide success message in 3 seconds
    setTimeout(() => {
        let box = document.getElementById("alertBox");
        if (box) box.style.display = "none";
    }, 3000);
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
