<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Password Error</title>
</head>
<body class="p-3">

<div class="container mt-3">
    <h2>Password Error</h2>

    <%
        String msg = (String) request.getAttribute("msg2");
        if (msg != null) {
    %>
        <div class="alert alert-danger">
            <%= msg %>
        </div>
    <%
        }
    %>

    <a href="changePassword.jsp" class="btn btn-primary">Go Back</a>
</div>

</body>
</html>
