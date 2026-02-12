<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Doctor" %>

<%
    Doctor d = (Doctor) session.getAttribute("doctorData");
    if (d == null) {
        response.sendRedirect("doctorLogin.jsp");
        return;
    }

    boolean isEdit = request.getParameter("edit") != null;
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doctor Profile</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
        body {
            background: linear-gradient(to bottom right, #4e73df, #1cc88a);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        .profile-card {
            background: #fff;
            border-radius: 18px;
            padding: 40px;
            width: 100%;
            max-width: 520px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            animation: fadeIn 0.6s ease-in-out;
        }
        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }
        .title {
            font-size: 32px;
            font-weight: 700;
            color: #4e73df;
            text-align: center;
        }
        .info-box {
            background: #f1f5f9;
            border-radius: 10px;
            padding: 12px 18px;
            margin-top: 12px;
        }
    </style>
</head>

<body>

<div class="profile-card">

    <h2 class="title">Doctor Profile</h2>
    <hr>

    <form action="UpdateDoctorController" method="post">

        <!-- Name -->
        <div class="info-box">
            <label class="fw-bold text-primary">Full Name:</label>
            <% if (!isEdit) { %>
                <div><%= d.getName() %></div>
            <% } else { %>
                <input type="text" name="name" class="form-control" value="<%= d.getName() %>">
            <% } %>
        </div>

        <!-- Email -->
        <div class="info-box">
            <label class="fw-bold text-primary">Email:</label>
            <% if (!isEdit) { %>
                <div><%= d.getEmail() %></div>
            <% } else { %>
                <input type="email" name="email" class="form-control" value="<%= d.getEmail() %>">
            <% } %>
        </div>

        <!-- Password -->
        <div class="info-box">
            <label class="fw-bold text-primary">Password:</label>
            <% if (!isEdit) { %>
                <div>******</div>
            <% } else { %>
                <input type="password" name="password" class="form-control" value="<%= d.getPassword() %>">
            <% } %>
        </div>

        <hr>

        <!-- Buttons -->
        <div class="d-flex justify-content-between">

            <!-- Back Button -->
            <a href="doctorDashboard.jsp" class="btn btn-primary px-4">Back</a>

            <% if (!isEdit) { %>

                <!-- Edit Button -->
                <a href="doctorProfile.jsp?edit=true" class="btn btn-warning px-4">Edit</a>

            <% } else { %>

                <!-- Submit Button -->
                <button type="submit" class="btn btn-success px-4">Submit</button>

            <% } %>

        </div>

    </form>

</div>

</body>
</html>
