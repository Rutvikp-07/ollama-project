<%@ page session="true" %>
<%
    String loggedUser = (String) session.getAttribute("loggedUser");
%>

<!-- BOOTSTRAP LINKS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">

<style>
    /* ===============================
       Premium Modern Navbar
    ================================ */
    .navbar-custom {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        box-shadow: 0 8px 32px rgba(102, 126, 234, 0.2);
        backdrop-filter: blur(10px);
        height: 70px !important;
        border-radius: 0;
        margin-top: 0;
        padding: 0 24px !important;
        transition: all 0.3s ease;
    }

    .navbar-custom.scrolled {
        box-shadow: 0 4px 20px rgba(102, 126, 234, 0.3);
        height: 65px !important;
    }

    /* Remove default Bootstrap padding */
    .navbar-custom .container {
        padding-top: 0 !important;
        padding-bottom: 0 !important;
        max-width: 1400px;
    }

    .navbar-brand {
        font-size: 1.5rem;
        font-weight: 800;
        color: white !important;
        letter-spacing: 0.5px;
        transition: all 0.3s ease;
        text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    .navbar-brand:hover {
        transform: scale(1.05);
        text-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
    }

    .navbar-custom .nav-link {
        color: rgba(255, 255, 255, 0.9) !important;
        font-weight: 600;
        font-size: 0.95rem;
        padding: 8px 18px !important;
        border-radius: 10px;
        transition: all 0.3s ease;
        position: relative;
        letter-spacing: 0.3px;
    }

    .navbar-custom .nav-link::before {
        content: '';
        position: absolute;
        bottom: 5px;
        left: 50%;
        transform: translateX(-50%);
        width: 0;
        height: 2px;
        background: white;
        transition: width 0.3s ease;
    }

    .navbar-custom .nav-link:hover {
        background: rgba(255, 255, 255, 0.15);
        color: white !important;
        transform: translateY(-2px);
    }

    .navbar-custom .nav-link:hover::before {
        width: 60%;
    }

    .navbar-custom .nav-link.active {
        background: rgba(255, 255, 255, 0.2);
        color: white !important;
    }

    /* User Profile Icon */
    .user-profile-icon {
        width: 38px;
        height: 38px;
        background: rgba(255, 255, 255, 0.2);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.3s ease;
        cursor: pointer;
        border: 2px solid rgba(255, 255, 255, 0.3);
    }

    .user-profile-icon:hover {
        background: rgba(255, 255, 255, 0.3);
        transform: scale(1.1);
        border-color: white;
    }

    .user-profile-icon i {
        font-size: 1.3rem;
        color: white;
    }

    /* Login Button */
    .btn-login {
        background: white;
        color: #667eea !important;
        font-weight: 700;
        padding: 8px 24px !important;
        border-radius: 10px;
        border: 2px solid white;
        transition: all 0.3s ease;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    .btn-login:hover {
        background: transparent;
        color: white !important;
        transform: translateY(-2px);
        box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
    }

    /* Dropdown Menu */
    .dropdown-menu {
        border: none;
        border-radius: 12px;
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.12);
        padding: 8px;
        margin-top: 12px !important;
        min-width: 220px;
        animation: slideDown 0.3s ease;
    }

    @keyframes slideDown {
        from {
            opacity: 0;
            transform: translateY(-10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .dropdown-item {
        border-radius: 8px;
        padding: 10px 16px;
        font-weight: 500;
        transition: all 0.2s ease;
        color: #334155;
    }

    .dropdown-item:hover {
        background: linear-gradient(135deg, #667eea, #764ba2);
        color: white;
        transform: translateX(4px);
    }

    .dropdown-item:first-child {
        color: #667eea;
        font-weight: 700;
        pointer-events: none;
        background: #f8fafc;
    }

    .dropdown-divider {
        margin: 8px 0;
        border-top: 1px solid #e2e8f0;
    }

    /* Mobile toggle */
    .navbar-toggler {
        border: 2px solid rgba(255, 255, 255, 0.5);
        padding: 6px 10px;
        border-radius: 8px;
        transition: all 0.3s ease;
    }

    .navbar-toggler:focus {
        box-shadow: 0 0 0 3px rgba(255, 255, 255, 0.3);
    }

    .navbar-toggler:hover {
        background: rgba(255, 255, 255, 0.1);
        border-color: white;
    }

    .navbar-toggler-icon {
        background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 30 30'%3e%3cpath stroke='rgba%28255, 255, 255, 1%29' stroke-linecap='round' stroke-miterlimit='10' stroke-width='2' d='M4 7h22M4 15h22M4 23h22'/%3e%3c/svg%3e");
    }

    /* Mobile styles */
    @media (max-width: 991px) {
        .navbar-custom {
            height: auto !important;
            padding: 12px 20px !important;
        }

        .navbar-collapse {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 12px;
            padding: 16px;
            margin-top: 16px;
        }

        .navbar-nav .nav-link {
            padding: 12px 16px !important;
            margin: 4px 0;
        }

        .navbar-nav .nav-link::before {
            display: none;
        }

        .btn-login {
            width: 100%;
            text-align: center;
            margin-top: 8px;
        }

        .dropdown-menu {
            background: rgba(255, 255, 255, 0.98);
        }
    }

    /* Add spacing below navbar */
    body {
        padding-top: 70px;
    }

    /* Navbar indicator dot */
    .nav-item.active .nav-link::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 50%;
        transform: translateX(-50%);
        width: 6px;
        height: 6px;
        background: white;
        border-radius: 50%;
    }
</style>

<nav class="navbar navbar-expand-lg fixed-top navbar-custom" id="mainNavbar">
    <div class="container">

        <!-- Brand -->
        <a class="navbar-brand" href="index.jsp">
            <i class="bi bi-chat-dots-fill me-2"></i>DYPSEM
        </a>

        <!-- Mobile toggle -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Menu Items -->
        <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
            <ul class="navbar-nav align-items-center">

                <li class="nav-item px-2">
                    <a class="nav-link" href="about.jsp">
                        <i class="bi bi-info-circle me-1"></i>About Us
                    </a>
                </li>

                <li class="nav-item px-2">
                    <a class="nav-link" href="feedback.jsp">
                        <i class="bi bi-chat-left-heart me-1"></i>Feedback
                    </a>
                </li>

                <li class="nav-item px-2">
                    <a class="nav-link" href="login.jsp">
                        <i class="bi bi-chat-square-text me-1"></i>Chat
                    </a>
                </li>

                <% if (loggedUser == null) { %>

                <li class="nav-item px-2">
                    <a class="nav-link btn-login" href="login.jsp">
                        <i class="bi bi-box-arrow-in-right me-2"></i>Login
                    </a>
                </li>

                <% } else { %>

                <li class="nav-item dropdown px-2">
                    <a class="nav-link dropdown-toggle user-profile-icon" href="#" id="navbarDropdown"
                       role="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="bi bi-person-circle"></i>
                    </a>

                    <ul class="dropdown-menu dropdown-menu-end">
                        <li>
                            <a class="dropdown-item">
                                <i class="bi bi-person-fill me-2"></i>
                                <%= loggedUser %>
                            </a>
                        </li>
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <a class="dropdown-item" href="chat.jsp">
                                <i class="bi bi-chat-dots me-2"></i>Chat
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="profile.jsp">
                                <i class="bi bi-gear me-2"></i>Settings
                            </a>
                        </li>
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <a class="dropdown-item" href="logout">
                                <i class="bi bi-box-arrow-right me-2"></i>Logout
                            </a>
                        </li>
                    </ul>
                </li>

                <% } %>

            </ul>
        </div>

    </div>
</nav>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Add scroll effect to navbar
    window.addEventListener('scroll', function() {
        const navbar = document.getElementById('mainNavbar');
        if (window.scrollY > 50) {
            navbar.classList.add('scrolled');
        } else {
            navbar.classList.remove('scrolled');
        }
    });

    // Add active state to current page
    document.addEventListener('DOMContentLoaded', function() {
        const currentPath = window.location.pathname;
        const navLinks = document.querySelectorAll('.navbar-nav .nav-link');

        navLinks.forEach(link => {
            if (link.getAttribute('href') && currentPath.includes(link.getAttribute('href'))) {
                link.classList.add('active');
                link.closest('.nav-item').classList.add('active');
            }
        });
    });

    // Close mobile menu when clicking a link
    document.querySelectorAll('.navbar-nav .nav-link').forEach(link => {
        link.addEventListener('click', function() {
            const navbarCollapse = document.querySelector('.navbar-collapse');
            if (navbarCollapse.classList.contains('show')) {
                bootstrap.Collapse.getInstance(navbarCollapse).hide();
            }
        });
    });
</script>