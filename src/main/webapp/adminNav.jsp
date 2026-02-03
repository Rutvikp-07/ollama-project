<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    body, html {
        margin: 0; padding: 0;
        font-family: 'Poppins', sans-serif;
        background: #f1f5f9;
        color: #374151;
    }

    /* NAVBAR */
    .navbar-custom {
        position: fixed;
        top: 0; left: 0; right: 0;
        height: 60px;
        background: linear-gradient(135deg, #a5b4fc, #f9a8d4);
        box-shadow: 0 4px 15px rgba(99, 102, 241, 0.25);
        display: flex;
        align-items: center;
        padding: 0 1.2rem;
        z-index: 1100;
    }

    .navbar-custom .sidebar-toggle {
        background: transparent;
        border: none;
        font-size: 1.7rem;
        margin-right: 1rem;
        color: #4c1d95;
        cursor: pointer;
        display: none;
    }

    .navbar-custom .brand {
        font-size: 1.4rem;
        font-weight: 700;
        color: #312e81;
        letter-spacing: 0.5px;
        text-decoration: none;
    }

    .navbar-custom .user-greet {
        margin-left: auto;
        color: #1e1b4b;
        font-weight: 600;
        font-size: 1rem;
    }

    /* SIDEBAR */
    #sidebarMenu {
        position: fixed;
        top: 60px;
        left: 0;
        width: 230px;
        height: calc(100vh - 60px);
        background: #ffffff;
        border-right: 1px solid #e5e7eb;
        box-shadow: 4px 0 12px rgba(99, 102, 241, 0.08);
        padding-top: 1rem;
        overflow-y: auto;
        transition: transform 0.3s ease-in-out;
    }

    #sidebarMenu ul {
        list-style: none;
        padding: 0;
        margin: 0;
    }

    #sidebarMenu a {
        display: block;
        padding: 0.85rem 1.4rem;
        text-decoration: none;
        color: #4b5563;
        font-weight: 600;
        font-size: 0.95rem;
        border-left: 4px solid transparent;
        border-radius: 0 12px 12px 0;
        transition: 0.25s;
    }

    #sidebarMenu a:hover,
    #sidebarMenu a.active {
        background: linear-gradient(90deg, #eef2ff, #fdf2f8);
        color: #4338ca;
        border-left-color: #6366f1;
        box-shadow: inset 0 0 6px rgba(99,102,241,0.15);
    }

    /* CONTENT AREA */
    .content-with-sidebar {
        margin-left: 230px;
        padding: 90px 35px 35px 35px;
        transition: margin-left 0.3s;
    }

    @media (max-width: 768px) {
        .navbar-custom .sidebar-toggle { display: block; }
        #sidebarMenu { transform: translateX(-100%); }
        #sidebarMenu.show { transform: translateX(0); }
        .content-with-sidebar { margin-left: 0; padding: 90px 20px; }
    }
</style>

<!-- NAVBAR -->
<nav class="navbar-custom">
    <button id="sidebarToggle" class="sidebar-toggle">&#9776;</button>
    <a href="#" class="brand">DYPSEM Admin</a>
    <div class="user-greet">Hello Admin!</div>
</nav>

<!-- SIDEBAR -->
<nav id="sidebarMenu">
    <ul>
        <li><a href="admin.jsp" class="<%= request.getRequestURI().endsWith("index.jsp") ? "active" : "" %>">Dashboard</a></li>
        <li><a href="adminuser.jsp" class="<%= request.getRequestURI().endsWith("adminuser.jsp") ? "active" : "" %>">Users</a></li>
        <li><a href="adreport.jsp" class="<%= request.getRequestURI().endsWith("adreport.jsp") ? "active" : "" %>">Reports</a></li>
        <li><a href="adfeedback.jsp" class="<%= request.getRequestURI().endsWith("adfeedback.jsp") ? "active" : "" %>">Feedback</a></li>
        <li><a href="index.jsp">Logout</a></li>
    </ul>
</nav>

<script>
    const btn = document.getElementById('sidebarToggle');
    const menu = document.getElementById('sidebarMenu');

    btn.addEventListener('click', () => {
        menu.classList.toggle('show');
    });
</script>
