<%@page import="model.PatientModel"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
PatientModel user = (PatientModel) session.getAttribute("data");
String username = user != null ? user.getName() : null;
%>

<%
String msg = (String) session.getAttribute("msg");
if (msg != null) {
%>
<div class="alert alert-success"><%=msg%></div>
<%
session.removeAttribute("msg");
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Medi Care</title>

<!-- CSS FILES -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Open+Sans:wght@300;400;600;700&display=swap" rel="stylesheet">
<link href="css/bootstrap.min.css" rel="stylesheet">
<link href="css/bootstrap-icons.css" rel="stylesheet">
<link href="css/owl.carousel.min.css" rel="stylesheet">
<link href="css/owl.theme.default.min.css" rel="stylesheet">
<link href="css/templatemo-medic-care.css" rel="stylesheet">

<style>
.dropdown-menu {
    border-radius: 15px;
    padding: 10px;
}

.dropdown-item {
    border-radius: 10px;
    padding: 10px 18px;
    transition: 0.3s;
}

.dropdown-item:hover {
    background-color: #e9f2ff;
    font-weight: 600;
}

.dropdown-item.text-danger:hover {
    background-color: #ffe5e5;
}
</style>

</head>
<body id="top">

    <main>

        <!-- NAVBAR -->
        <nav class="navbar navbar-expand-lg bg-light fixed-top shadow-lg">
            <div class="container">
                <a class="navbar-brand mx-auto d-lg-none" href="index.jsp">
                    Medic Care <strong class="d-block">Health Specialist</strong>
                </a>

                <button class="navbar-toggler" type="button"
                    data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav mx-auto">

                        <li class="nav-item active"><a class="nav-link" href="#hero">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="#about">About</a></li>
                        <li class="nav-item"><a class="nav-link" href="#timeline">Timeline</a></li>

                        <a class="navbar-brand d-none d-lg-block" href="index.jsp">
                            Medic Care <strong class="d-block">Health Specialist</strong>
                        </a>

                        <li class="nav-item"><a class="nav-link" href="#reviews">Testimonials</a></li>
                        <li class="nav-item"><a class="nav-link" href="userAppointments.jsp">My Appointments</a></li>
                        <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>

                        <% if (username != null) { %>
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle fw-bold text-primary" href="#"
                                id="userDropdown" role="button" data-bs-toggle="dropdown">
                                👤 <%=username%>
                            </a>

                            <ul class="dropdown-menu dropdown-menu-end shadow">
                                <li><a class="dropdown-item" href="editProfile.jsp"><i class="bi bi-person-lines-fill me-2"></i>Edit Profile</a></li>
                                <li><a class="dropdown-item" href="changePassword.jsp"><i class="bi bi-key me-2"></i>Change Password</a></li>

                                <li><hr class="dropdown-divider"></li>

                                <li><a class="dropdown-item text-danger fw-bold" href="logout.jsp">
                                    <i class="bi bi-box-arrow-right me-2"></i>Logout</a>
                                </li>
                            </ul>
                        </li>
                        <% } else { %>

                        <li class="nav-item">
                            <a class="nav-link btn btn-primary text-white px-3" href="login.jsp" style="border-radius:20px;">Login</a>
                        </li>

                        <% } %>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- HERO SECTION -->
        <section class="hero" id="hero">
            <div class="container">
                <div class="row">
                    <div class="col-12">

                        <div id="myCarousel" class="carousel slide carousel-fade" data-bs-ride="carousel">
                            <div class="carousel-inner">
                                <div class="carousel-item active">
                                    <img src="images/slider/portrait-successful-mid-adult-doctor-with-crossed-arms.jpg"
                                        class="img-fluid" alt="">
                                </div>
                                <div class="carousel-item">
                                    <img src="images/slider/young-asian-female-dentist-white-coat-posing-clinic-equipment.jpg"
                                        class="img-fluid" alt="">
                                </div>
                                <div class="carousel-item">
                                    <img src="images/slider/doctor-s-hand-holding-stethoscope-closeup.jpg"
                                        class="img-fluid" alt="">
                                </div>
                            </div>
                        </div>

                        <div class="heroText d-flex flex-column justify-content-center">
                            <h1 class="mt-auto mb-2">
                                Better
                                <div class="animated-info">
                                    <span class="animated-item">health</span>
                                    <span class="animated-item">days</span>
                                    <span class="animated-item">lives</span>
                                </div>
                            </h1>
                            <p class="mb-4">Medic Care is a Bootstrap 5 Template provided by TemplateMo.</p>

                            <div class="heroLinks d-flex flex-wrap align-items-center">
                                <a class="custom-link me-4" href="#about" data-hover="Learn More">Learn More</a>
                                <p class="contact-phone mb-0"><i class="bi-phone"></i> 010-020-0340</p>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </section>

        <!-- ABOUT SECTION -->
        <section class="section-padding" id="about">
            <div class="container">
                <div class="row">

                    <div class="col-lg-6 col-md-6 col-12">
                        <h2 class="mb-lg-3 mb-3">Meet Dr. Carson</h2>
                        <p>Protect yourself and others by wearing masks and washing hands frequently.</p>
                        <p>You can feel free to use this template for your medical profession or health care website.</p>
                    </div>

                    <div class="col-lg-4 col-md-5 col-12 mx-auto">
                        <div class="featured-circle bg-white shadow-lg d-flex justify-content-center align-items-center">
                            <p class="featured-text">
                                <span class="featured-number">12</span> Years<br>of Experiences
                            </p>
                        </div>
                    </div>

                </div>
            </div>
        </section>

        <!-- GALLERY -->
        <section class="gallery">
            <div class="container">
                <div class="row">
                    <div class="col-lg-6 col-6 ps-0">
                        <img src="images/gallery/medium-shot-man-getting-vaccine.jpg"
                             class="img-fluid galleryImage" alt="">
                    </div>

                    <div class="col-lg-6 col-6 pe-0">
                        <img src="images/gallery/female-doctor-with-presenting-hand-gesture.jpg"
                             class="img-fluid galleryImage" alt="">
                    </div>
                </div>
            </div>
        </section>

        <!-- TIMELINE SECTION -->
        <section class="section-padding pb-0" id="timeline">
            <div class="container">
                <div class="row">
                    <h2 class="text-center mb-lg-5 mb-4">Our Timeline</h2>

                    <!-- (Timeline cards unchanged) -->
                </div>
            </div>
        </section>

        <!-- REVIEWS SECTION -->
        <section class="section-padding pb-0" id="reviews">
            <div class="container">
                <div class="row">

                    <div class="col-12">
                        <h2 class="text-center mb-lg-5 mb-4">Our Patients</h2>

                        <div class="owl-carousel reviews-carousel">

                            <!-- (Reviews items unchanged) -->

                        </div>
                    </div>

                </div>
            </div>
        </section>

    </main>

    <!-- FOOTER -->
    <footer class="site-footer section-padding" id="contact">
        <div class="container">
            <div class="row">

                <div class="col-lg-5 me-auto col-12">
                    <h5 class="mb-lg-4 mb-3">Opening Hours</h5>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item">Sunday : Closed</li>
                        <li class="list-group-item">Mon–Fri <span>8:00 AM - 3:30 PM</span></li>
                        <li class="list-group-item">Saturday <span>10:30 AM - 5:30 PM</span></li>
                    </ul>
                </div>

                <div class="col-lg-2 col-md-6 col-12 my-4 my-lg-0">
                    <h5 class="mb-lg-4 mb-3">Our Clinic</h5>
                    <p><a href="mailto:hello@company.co">hello@company.co</a></p>
                    <p>123 Digital Art Street, San Diego, CA 92123</p>
                </div>

                <div class="col-lg-3 col-md-6 col-12 ms-auto">
                    <h5 class="mb-lg-4 mb-2">Socials</h5>
                    <ul class="social-icon">
                        <li><a href="#" class="social-icon-link bi-facebook"></a></li>
                        <li><a href="#" class="social-icon-link bi-twitter"></a></li>
                        <li><a href="#" class="social-icon-link bi-instagram"></a></li>
                        <li><a href="#" class="social-icon-link bi-youtube"></a></li>
                    </ul>

                    <p class="copyright-text">
                        Copyright © Medic Care 2021<br>
                        Design: TemplateMo
                    </p>
                    <p class="copyright-text">
                        Distributed By: Themewagon
                    </p>
                </div>

            </div>
        </div>
    </footer>

    <!-- SCRIPT FILES -->
    <script src="js/jquery.min.js"></script>
    <script src="js/bootstrap.bundle.min.js"></script>
    <script src="js/owl.carousel.min.js"></script>
    <script src="js/scrollspy.min.js"></script>
    <script src="js/custom.js"></script>

</body>
</html>
