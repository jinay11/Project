<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="model.PatientModel"%>
<%
PatientModel user = (PatientModel) session.getAttribute("data");
if(user == null){
    response.sendRedirect("login.jsp");
    return;
}



%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #e0f2fe, #dbeafe);
        min-height: 100vh;
    }
    .card {
        border-radius: 20px;
        box-shadow: 0 6px 18px rgba(0,0,0,0.15);
        border: none;
    }
    .btn-change {
        background: #0891b2;
        color: white;
        font-weight: bold;
        border-radius: 30px;
        padding: 10px 40px;
        transition: 0.3s;
    }
    .btn-change:hover {
        background: #0e7490;
    }
</style>

</head>
<body>

<div class="container py-5">
    <div class="row d-flex justify-content-center">
        <div class="col-md-5">

            <div class="card p-4">
                <h3 class="text-center fw-bold text-primary">Change Password</h3>
                <hr>

                <form action="RegisterServlet" method="post">
                    <input type="hidden" name="action" value="changePassword">
                    <input type="hidden" name="id" value="<%= user.getId() %>">

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Current Password</label>
                        <input type="password" class="form-control" name="currentPassword" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">New Password</label>
                        <input type="password" class="form-control" name="newPassword" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Confirm New Password</label>
                        <input type="password" class="form-control" name="confirmPassword" required>
                    </div>

                    <div class="text-center">
                        <button type="submit" class="btn btn-change">Update Password</button>
                    </div>

                </form>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
