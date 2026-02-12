<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Login | MediCare</title>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<!-- Bootstrap 5 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Icons -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #33ccff, #0066ff);
        font-family: 'Poppins', sans-serif;
        height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .login-card {
        background: #fff;
        border-radius: 20px;
        padding: 35px;
        width: 380px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        animation: fadeIn 0.7s ease-in-out;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: scale(0.9); }
        to { opacity: 1; transform: scale(1); }
    }

    .login-card h3 {
        font-weight: 600;
        color: #0d6efd;
        text-align: center;
        margin-bottom: 20px;
    }

    .btn-primary {
        width: 100%;
        padding: 10px;
        font-size: 16px;
        border-radius: 30px;
    }

    .form-control {
        border-radius: 10px;
        padding: 10px;
    }

    .footer-text {
        text-align: center;
        margin-top: 10px;
        font-size: 14px;
    }
</style>

</head>
<body>

<!-- Doctor Login Card -->
<div class="login-card">

    <h3><i class="fa-solid fa-user-doctor"></i> Doctor Login</h3>

    <form action="doctorLogin" method="post">

        <!-- Email -->
        <div class="mb-3">
            <label class="form-label">Email Address</label>
            <div class="input-group">
                <span class="input-group-text"><i class="fa-solid fa-envelope"></i></span>
                <input type="email" name="email" class="form-control" placeholder="Enter email" required>
            </div>
        </div>

        <!-- Password -->
        <div class="mb-3">
            <label class="form-label">Password</label>
            <div class="input-group">
                <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
                <input type="password" name="password" class="form-control" placeholder="Enter password" required>
            </div>
        </div>

        <!-- Login Button -->
        <button type="submit" class="btn btn-primary">
            <i class="fa-solid fa-right-to-bracket"></i> Login
        </button>

    </form>

    <p class="footer-text">Not a doctor? <a href="index.jsp">Go back</a></p>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
