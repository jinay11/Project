<%@page import="model.Admin"%>
<%@page import="dao.DoctorDAO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="model.Doctor"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
Admin a = (Admin) session.getAttribute("adminData");
if (a == null) {
    response.sendRedirect("adminLogin.jsp");
    return;
}

ArrayList<Doctor> drList = DoctorDAO.getAllDoctors();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor List</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background-color: #f7f7f7;
}
.table-card {
    margin-top: 40px;
    border-radius: 10px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    background: #fff;
    padding: 20px;
}
</style>

</head>
<body>

<div class="container">

    <div class="text-center mt-4">
        <h2 class="fw-bold text-primary">Admin Dashboard</h2>
        <p class="text-muted">Manage Doctors</p>
    </div>

    <!-- ADD DOCTOR FORM -->
    <div class="card p-4 mt-4 shadow-sm">
        <h4 class="text-success">Add New Doctor</h4>

        <form action="AddDoctorController" method="post" class="row g-3 mt-2">

            <div class="col-md-4">
                <label class="form-label">Doctor Name</label>
                <input type="text" name="name" class="form-control" required>
            </div>

            <div class="col-md-4">
                <label class="form-label">Doctor Email</label>
                <input type="email" name="email" class="form-control" required>
            </div>

            <div class="col-md-4">
                <label class="form-label">Password</label>
                <input type="password" name="password" class="form-control" required>
            </div>

            <div class="col-12">
                <button class="btn btn-primary">Add Doctor</button>
            </div>
        </form>
    </div>


    <!-- DOCTOR LIST -->
    <div class="table-card">
        <h4 class="mb-3">All Registered Doctors</h4>

        <table class="table table-striped table-hover align-middle">
            <thead class="table-dark">
                <tr>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Action</th>
                </tr>
            </thead>

            <tbody>
                <%
                for (Doctor doc : drList) {
                %>
                <tr>
                    <td><%=doc.getName()%></td>
                    <td><%=doc.getEmail()%></td>

                    <td>
                        <form action="DeleteDoctorController" method="post" style="display:inline;">
                            <input type="hidden" name="id" value="<%= doc.getId() %>">
                            <button type="submit" class="btn btn-danger btn-sm"
                                onclick="return confirm('Are you sure you want to delete this doctor?');">
                                Delete
                            </button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
