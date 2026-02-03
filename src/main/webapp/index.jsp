<%@ page session="true" %>
<%
    String loggedUser = (String) session.getAttribute("loggedUser");
%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DISHA Chatbot</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

    <!-- FontAwesome for Footer Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

    <style>
        /* Navbar */
        .navbar-custom {
            border-radius: 50px;
            margin-top: 5px;
            background: linear-gradient(90deg, #dbeafe, #fef9c3);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .navbar-custom .nav-link {
            color: #0f172a !important;
            font-weight: 500;
            transition: color 0.3s ease;
        }

        .navbar-custom .nav-link:hover {
            color: #2563eb !important;
        }

        .navbar-custom .navbar-brand {
            color: #0f172a !important;
            font-weight: 600;
        }

        /* Horizontal images */
        .top-images {
            display: flex;
            gap: 15px;
            padding: 15px 20px;
            margin-top: 90px;
        }

        .top-images img {
            width: 80px;
            border-radius: 12px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
        }

        .top-images img:hover {
            transform: scale(1.05);
        }

        /* Buttons */
        .btn-custom {
            background: linear-gradient(135deg, #6ee7b7, #3b82f6);
            color: #ffffff;
            border-radius: 1rem;
            font-weight: 500;
            padding: 0.9rem 1.5rem;
            font-size: 1.05rem;
            transition: 0.3s;
            border: none;
        }

        .btn-custom:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(59, 130, 246, 0.4);
        }

        /* DISHA Title */
        .disha-title {
            font-size: 120px;
            font-weight: 800;
            letter-spacing: 4px;
            text-transform: uppercase;
            background: linear-gradient(90deg, #f59e0b, #3b82f6);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Mission/Vision Cards */
        .card-body h3 { color: #f59e0b; }
        .card-body h5 { color: #1e293b; line-height: 1.6; }
        .bi { color: #3b82f6; }
        .card:hover {
            transform: translateY(-8px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            transition: 0.4s ease;
        }

        /* Why Choose Us section */
        .features {
            background: linear-gradient(135deg, #6ee7b7, #3b82f6);
            color: white;
            padding: 60px 0;
            text-align: center;
        }

        .feature-card {
            background: rgba(255,255,255,0.15);
            border-radius: 20px;
            padding: 20px;
            transition: 0.3s;
        }

        .feature-card:hover {
            background: rgba(255,255,255,0.3);
            transform: scale(1.05);
        }

        /* Scroll reveal */
        .reveal {
            opacity: 0;
            transform: translateY(50px);
            transition: all 0.8s ease;
        }
        .reveal.active {
            opacity: 1;
            transform: translateY(0);
        }

        /* === NEW FOOTER === */
        .custom-footer {
            background: #000;
            padding: 40px 20px;
            text-align: center;
            color: #fff;
            margin-top: 0px;
        }

        .footer-icons a {
            display: inline-block;
            margin: 0 10px;
            width: 40px;
            height: 40px;
            background: #fff;
            color: #000;
            border-radius: 50%;
            line-height: 40px;
            font-size: 20px;
            transition: 0.3s;
        }

        .footer-icons a:hover {
            transform: scale(1.1);
            background: #00aced;
        }

        .footer-menu {
            list-style: none;
            padding: 0;
            margin: 20px 0;
        }

        .footer-menu li {
            display: inline-block;
            margin: 0 15px;
        }

        .footer-menu a {
            color: #fff;
            font-size: 16px;
            text-decoration: none;
        }

        .footer-menu a:hover {
            color: #00aced;
        }

        .footer-copy {
            font-size: 14px;
            opacity: 0.8;
            margin-top: 20px;
        }
    </style>
</head>

<body style="background-image: url(static/img/chat.png); background-repeat: no-repeat;">

<!-- Navbar -->
<nav class="navbar navbar-expand-lg fixed-top navbar-custom">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">DYPSEM</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav align-items-center">
                <li class="nav-item px-3"><a class="nav-link active" href="about.jsp">ABOUT US</a></li>
                <li class="nav-item px-3"><a class="nav-link active" href="feedback.jsp">FEEDBACK</a></li>
                <li class="nav-item px-3"><a class="nav-link active" href="login.jsp">CHAT</a></li>

                <% if (loggedUser == null) { %>
                <li class="nav-item px-3">
                    <a class="nav-link active" href="login.jsp">LOGIN</a>
                </li>
                <% } else { %>
                <li class="nav-item dropdown px-3">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-person-circle fs-4"></i>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item">Welcome, <%= loggedUser %></a></li>
                        <li><a class="dropdown-item" href="chat.jsp">Chat</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="logout">Logout</a></li>
                    </ul>
                </li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>

<!-- Horizontal images -->
<div class="top-images mt-8">
    <img src="static/img/1.jpeg">
    <img src="static/img/2.jpeg">
    <img src="static/img/3.jpeg">
    <img src="static/img/4.jpeg">
</div>

<!-- Hero -->
<section class="container-fluid py-5">
    <div class="row align-items-center">
        <div class="col-md-6 offset-md-2 text-start">
            <h4 style="color: white; font-size: 45px;">Welcome To</h4>
            <h1 class="disha-title">DISHA</h1><br>
            <p style="color: black; font-size: 16px; background-color: #fff69d; width: fit-content; padding: 8px 20px; border-radius: 10px;">
                Get all your college-related queries <br> answered 24/7 with our smart <br> virtual assistant
            </p>

            <% if (loggedUser == null) { %>
            <div class="d-flex gap-3 mt-3">
                <a href="login.jsp"><button class="btn btn-custom">LOGIN</button></a>
                <a href="registration.jsp"><button class="btn btn-custom">REGISTER</button></a>
            </div>
            <% } else { %>
            <div class="d-flex gap-3 mt-3">
                <a href="chat.jsp"><button class="btn btn-custom">CONTINUE CHAT</button></a>
                <a href="logout"><button class="btn btn-custom">LOGOUT</button></a>
            </div>
            <% } %>
        </div>
    </div>
</section>

<!-- Mission & Vision -->
<div style="height: auto; background-color: #e7f1ff; margin-top: 0%;" class="reveal">
    <h1 style="color: black; text-align: center; padding-top: 3%;">OUR MISSION & VISION</h1>
    <h4 style="text-align: center;">DISHA COLLEGE INQUIRY CHATBOT</h4>

    <div class="container">
        <div class="row" style="margin-top: 10px;">
            <div class="card" style="width: 350px; margin: 50px auto; text-align: center; background: transparent; border: 0;">
                <div class="card-head"><i class="bi bi-bullseye fs-1"></i></div>
                <div class="card-body"><h3>MISSION</h3><h5>To empower every student with instant, accurate, and personalized information.</h5></div>
            </div>

            <div class="card" style="width: 350px; margin: 50px auto; text-align: center; background: transparent; border: 0;">
                <div class="card-head"><i class="bi bi-eye fs-1"></i></div>
                <div class="card-body"><h3>VISION</h3><h5>To be the most trusted digital companion for students worldwide.</h5></div>
            </div>

            <div class="card" style="width: 350px; margin: 50px auto; text-align: center; background: transparent; border: 0;">
                <div class="card-head"><i class="bi bi-heart fs-1"></i></div>
                <div class="card-body"><h3>CORE VALUES</h3><h5>Honesty, Innovation, Student First, Access, Partnership.</h5></div>
            </div>
        </div>
    </div>
</div>

<!-- WHY CHOOSE US -->
<section class="features reveal">
    <h1>WHY CHOOSE DISHA?</h1>
    <div class="container mt-4">
        <div class="row">

            <div class="col-md-4">
                <div class="feature-card">
                    <i class="bi bi-lightning-charge fs-1"></i>
                    <h4>Instant Answers</h4>
                    <p>Get your college queries solved in seconds.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-card">
                    <i class="bi bi-shield-check fs-1"></i>
                    <h4>Trusted Info</h4>
                    <p>Verified by official college sources.</p>
                </div>
            </div>

            <div class="col-md-4">
                <div class="feature-card">
                    <i class="bi bi-globe2 fs-1"></i>
                    <h4>Available 24/7</h4>
                    <p>Your virtual counselor – always online.</p>
                </div>
            </div>

        </div>
    </div>
</section>

<!-- FOOTER (NEW) -->
<footer class="custom-footer">
    <div class="footer-icons">
        <a href="#"><i class="fab fa-facebook-f"></i></a>
        <a href="#"><i class="fab fa-instagram"></i></a>
        <a href="#"><i class="fab fa-twitter"></i></a>
        <a href="#"><i class="fab fa-google"></i></a>
        <a href="#"><i class="fab fa-youtube"></i></a>
    </div>

    <ul class="footer-menu">
        <li><a href="index.jsp">Home</a></li>
        <li><a href="news.jsp">News</a></li>
        <li><a href="about.jsp">About</a></li>
        <li><a href="contact.jsp">Contact</a></li>
        <li><a href="team.jsp">Team</a></li>
    </ul>

    <p class="footer-copy">Copyright © 2025 | Designed by DISHA</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

<script>
    window.addEventListener("scroll", function(){
        const reveals = document.querySelectorAll(".reveal");
        reveals.forEach((el) => {
            const windowHeight = window.innerHeight;
            const elementTop = el.getBoundingClientRect().top;
            if(elementTop < windowHeight - 100){
                el.classList.add("active");
            }
        });
    });
</script>

</body>
</html>
