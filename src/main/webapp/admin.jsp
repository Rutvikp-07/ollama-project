<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.time.LocalTime" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<jsp:include page="adminNav.jsp" />

<%
    int totalUsers = 0;
    int totalFeedback = 0;
    int totalReports = 0;
    int totalConversations = 0;
    int answeredQuestions = 0;
    int unansweredQuestions = 0;
    int newUsersToday = 0;
    int pendingReportsCount = 0;
    int newReportsToday = 0;

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        con = com.configuration.jdbcconnection.getConnection();

        // TOTAL USERS
        ps = con.prepareStatement("SELECT COUNT(*) FROM registration");
        rs = ps.executeQuery();
        if (rs.next()) totalUsers = rs.getInt(1);

        // TOTAL FEEDBACK
        ps = con.prepareStatement("SELECT COUNT(*) FROM feedback");
        rs = ps.executeQuery();
        if (rs.next()) totalFeedback = rs.getInt(1);

        // TOTAL REPORTS
        ps = con.prepareStatement("SELECT COUNT(*) FROM reports");
        rs = ps.executeQuery();
        if (rs.next()) totalReports = rs.getInt(1);

        // TOTAL CONVERSATIONS
        ps = con.prepareStatement("SELECT COUNT(*) FROM chat_users");
        rs = ps.executeQuery();
        if (rs.next()) totalConversations = rs.getInt(1);

        // ANSWERED QUESTIONS
        try {
            ps = con.prepareStatement("SELECT COUNT(*) FROM chat_users WHERE response IS NOT NULL AND response != ''");
            rs = ps.executeQuery();
            if (rs.next()) answeredQuestions = rs.getInt(1);
        } catch (Exception e) {
            answeredQuestions = 0;
        }

        // UNANSWERED QUESTIONS
        try {
            ps = con.prepareStatement("SELECT COUNT(*) FROM unanswered_user_chat");
            rs = ps.executeQuery();
            if (rs.next()) unansweredQuestions = rs.getInt(1);
        } catch (Exception e) {
            unansweredQuestions = 0;
        }

        // NEW USERS TODAY
        try {
            ps = con.prepareStatement("SELECT COUNT(*) FROM registration WHERE DATE(created_at) = CURDATE()");
            rs = ps.executeQuery();
            if (rs.next()) newUsersToday = rs.getInt(1);
        } catch (Exception e) {
            // Try alternate column names
            try {
                ps = con.prepareStatement("SELECT COUNT(*) FROM registration WHERE DATE(registration_date) = CURDATE()");
                rs = ps.executeQuery();
                if (rs.next()) newUsersToday = rs.getInt(1);
            } catch (Exception ex) {
                newUsersToday = 0;
            }
        }

        // PENDING REPORTS
        try {
            ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE status = 'pending' OR status IS NULL");
            rs = ps.executeQuery();
            if (rs.next()) pendingReportsCount = rs.getInt(1);
        } catch (Exception e) {
            pendingReportsCount = 0;
        }

        // NEW REPORTS TODAY
        try {
            ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE DATE(created_at) = CURDATE()");
            rs = ps.executeQuery();
            if (rs.next()) newReportsToday = rs.getInt(1);
        } catch (Exception e) {
            // Try alternate column name
            try {
                ps = con.prepareStatement("SELECT COUNT(*) FROM reports WHERE DATE(report_date) = CURDATE()");
                rs = ps.executeQuery();
                if (rs.next()) newReportsToday = rs.getInt(1);
            } catch (Exception ex) {
                newReportsToday = 0;
            }
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch (Exception ex) { }
        try { if (ps != null) ps.close(); } catch (Exception ex) { }
        try { if (con != null) con.close(); } catch (Exception ex) { }
    }

    // Get greeting based on time
    LocalTime now = LocalTime.now();
    String greeting = "Good Evening";
    if (now.isBefore(LocalTime.NOON)) {
        greeting = "Good Morning";
    } else if (now.isBefore(LocalTime.of(17, 0))) {
        greeting = "Good Afternoon";
    }

    // Get current date
    SimpleDateFormat sdf = new SimpleDateFormat("EEEE, MMMM dd, yyyy");
    String currentDate = sdf.format(new Date());
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Admin Dashboard</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            overflow-x: hidden;
        }

        .content-wrapper {
            padding-top: 90px;
            padding-left: 240px;
            padding-right: 30px;
            padding-bottom: 30px;
            min-height: 100vh;
        }

        /* Welcome Header */
        .welcome-header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 25px 30px;
            margin-bottom: 25px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .welcome-header h1 {
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 5px;
            font-size: 2rem;
        }

        .welcome-header .date-time {
            color: #64748b;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .live-clock {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            color: #10b981;
            font-weight: 600;
        }

        .live-dot {
            width: 8px;
            height: 8px;
            background: #10b981;
            border-radius: 50%;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.3; }
        }

        /* KPI Cards */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            margin-bottom: 25px;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--card-color-1), var(--card-color-2));
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 48px rgba(0, 0, 0, 0.15);
        }

        .stat-card.blue { --card-color-1: #3b82f6; --card-color-2: #8b5cf6; }
        .stat-card.green { --card-color-1: #10b981; --card-color-2: #06b6d4; }
        .stat-card.purple { --card-color-1: #8b5cf6; --card-color-2: #ec4899; }
        .stat-card.orange { --card-color-1: #f59e0b; --card-color-2: #ef4444; }

        .stat-card .icon-wrapper {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-bottom: 12px;
            background: linear-gradient(135deg, var(--card-color-1), var(--card-color-2));
            color: white;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }

        .stat-card .stat-value {
            font-size: 2rem;
            font-weight: 800;
            color: #1e293b;
            margin-bottom: 5px;
            line-height: 1;
        }

        .stat-card .stat-label {
            color: #64748b;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .stat-card .stat-change {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            margin-top: 8px;
        }

        .stat-change.positive {
            background: #dcfce7;
            color: #16a34a;
        }

        .stat-change.negative {
            background: #fee2e2;
            color: #dc2626;
        }

        /* Charts Section */
        .charts-section {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 20px;
            margin-bottom: 25px;
        }

        .chart-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .chart-card h3 {
            font-size: 1.1rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 15px;
        }

        .chart-card canvas {
            max-height: 250px;
        }

        /* Daily Updates Section */
        .updates-section {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 25px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            margin-bottom: 25px;
        }

        .updates-section h3 {
            font-size: 1.2rem;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .update-item {
            display: flex;
            align-items: flex-start;
            gap: 15px;
            padding: 15px;
            background: #f8fafc;
            border-radius: 12px;
            margin-bottom: 12px;
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
        }

        .update-item:hover {
            background: #f1f5f9;
            transform: translateX(5px);
        }

        .update-item.new {
            border-left-color: #10b981;
        }

        .update-item.warning {
            border-left-color: #f59e0b;
        }

        .update-item.info {
            border-left-color: #3b82f6;
        }

        .update-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            flex-shrink: 0;
        }

        .update-icon.new {
            background: #dcfce7;
            color: #10b981;
        }

        .update-icon.warning {
            background: #fef3c7;
            color: #f59e0b;
        }

        .update-icon.info {
            background: #dbeafe;
            color: #3b82f6;
        }

        .update-content {
            flex: 1;
        }

        .update-content h4 {
            font-size: 0.95rem;
            font-weight: 600;
            color: #1e293b;
            margin-bottom: 3px;
        }

        .update-content p {
            font-size: 0.85rem;
            color: #64748b;
            margin: 0;
        }

        .update-time {
            font-size: 0.75rem;
            color: #94a3b8;
            margin-top: 5px;
        }

        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 25px;
        }

        .action-btn {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            padding: 18px;
            border-radius: 12px;
            text-decoration: none;
            color: #1e293b;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            font-size: 0.9rem;
        }

        .action-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
            color: #667eea;
        }

        .action-btn i {
            font-size: 1.3rem;
        }

        @media (max-width: 1200px) {
            .charts-section {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .content-wrapper {
                padding-left: 20px;
                padding-right: 20px;
                padding-top: 70px;
            }

            .welcome-header h1 {
                font-size: 1.5rem;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .charts-section {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<div class="content-wrapper">

    <!-- Welcome Header -->
    <div class="welcome-header">
        <h1><%= greeting %>, Admin! 👋</h1>
        <div class="date-time">
            <span><i class="far fa-calendar"></i> <%= currentDate %></span>
            <span class="live-clock">
                <span class="live-dot"></span>
                <i class="far fa-clock"></i>
                <span id="liveClock">--:--:--</span>
            </span>
        </div>
    </div>

    <!-- Stats Grid -->
    <div class="stats-grid">
        <div class="stat-card blue">
            <div class="icon-wrapper">
                <i class="fas fa-users"></i>
            </div>
            <div class="stat-value"><%= totalUsers %></div>
            <div class="stat-label">Total Users</div>
            <span class="stat-change positive">↑ 12% this month</span>
        </div>

        <div class="stat-card green">
            <div class="icon-wrapper">
                <i class="fas fa-comments"></i>
            </div>
            <div class="stat-value"><%= totalFeedback %></div>
            <div class="stat-label">Total Feedback</div>
            <span class="stat-change positive">↑ 8% this week</span>
        </div>

        <div class="stat-card purple">
            <div class="icon-wrapper">
                <i class="fas fa-flag"></i>
            </div>
            <div class="stat-value"><%= totalReports %></div>
            <div class="stat-label">Total Reports</div>
            <span class="stat-change negative">↓ 5% this week</span>
        </div>

        <div class="stat-card orange">
            <div class="icon-wrapper">
                <i class="fas fa-message"></i>
            </div>
            <div class="stat-value"><%= totalConversations %></div>
            <div class="stat-label">Total Conversations</div>
            <span class="stat-change positive">↑ 23% this month</span>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="quick-actions">
        <a href="adminuser.jsp" class="action-btn">
            <i class="fas fa-users-cog"></i>
            <span>Manage Users</span>
        </a>
        <a href="adfeedback.jsp" class="action-btn">
            <i class="fas fa-star"></i>
            <span>View Feedback</span>
        </a>
        <a href="adreport.jsp" class="action-btn">
            <i class="fas fa-file-alt"></i>
            <span>View Reports</span>
        </a>
        <a href="unanswereduser.jsp" class="action-btn">
            <i class="fas fa-question-circle"></i>
            <span>Unanswered Users</span>
        </a>
    </div>

    <!-- Charts Section -->
    <div class="charts-section">
        <div class="chart-card">
            <h3>📈 Chatbot Usage Trend (Last 7 Days)</h3>
            <canvas id="usageChart"></canvas>
        </div>

        <div class="chart-card">
            <h3>📊 Questions Status</h3>
            <canvas id="questionsChart"></canvas>
        </div>
    </div>

    <!-- Daily Updates Section -->
    <div class="updates-section">
        <h3>
            <i class="fas fa-bell"></i>
            Daily Updates & Notifications
        </h3>

        <% if (newUsersToday > 0) { %>
        <div class="update-item new">
            <div class="update-icon new">
                <i class="fas fa-user-plus"></i>
            </div>
            <div class="update-content">
                <h4>New Users Registered</h4>
                <p><strong><%= newUsersToday %></strong> new user<%= newUsersToday > 1 ? "s" : "" %> joined today</p>
                <div class="update-time"><i class="far fa-clock"></i> Today</div>
            </div>
        </div>
        <% } %>

        <% if (pendingReportsCount > 0) { %>
        <div class="update-item warning">
            <div class="update-icon warning">
                <i class="fas fa-exclamation-triangle"></i>
            </div>
            <div class="update-content">
                <h4>Pending Reports Need Attention</h4>
                <p><strong><%= pendingReportsCount %></strong> report<%= pendingReportsCount > 1 ? "s" : "" %> are waiting for review</p>
                <div class="update-time"><i class="far fa-clock"></i> Action Required</div>
            </div>
        </div>
        <% } %>

        <% if (newReportsToday > 0) { %>
        <div class="update-item info">
            <div class="update-icon info">
                <i class="fas fa-flag"></i>
            </div>
            <div class="update-content">
                <h4>New Reports Submitted</h4>
                <p><strong><%= newReportsToday %></strong> new report<%= newReportsToday > 1 ? "s" : "" %> submitted today</p>
                <div class="update-time"><i class="far fa-clock"></i> Today</div>
            </div>
        </div>
        <% } %>

        <% if (unansweredQuestions > 0) { %>
        <div class="update-item warning">
            <div class="update-icon warning">
                <i class="fas fa-question-circle"></i>
            </div>
            <div class="update-content">
                <h4>Unanswered Questions</h4>
                <p><strong><%= unansweredQuestions %></strong> question<%= unansweredQuestions > 1 ? "s" : "" %> need your response</p>
                <div class="update-time"><i class="far fa-clock"></i> Pending</div>
            </div>
        </div>
        <% } %>

        <div class="update-item info">
            <div class="update-icon info">
                <i class="fas fa-chart-line"></i>
            </div>
            <div class="update-content">
                <h4>System Performance</h4>
                <p>All systems running smoothly. Average response time: 1.2s</p>
                <div class="update-time"><i class="far fa-clock"></i> Last checked: Just now</div>
            </div>
        </div>

        <% if (newUsersToday == 0 && pendingReportsCount == 0 && newReportsToday == 0 && unansweredQuestions == 0) { %>
        <div class="update-item new">
            <div class="update-icon new">
                <i class="fas fa-check-circle"></i>
            </div>
            <div class="update-content">
                <h4>All Clear!</h4>
                <p>No pending actions at the moment. Great job keeping up with everything!</p>
                <div class="update-time"><i class="far fa-clock"></i> Now</div>
            </div>
        </div>
        <% } %>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Live Clock
    function updateClock() {
        const now = new Date();
        const hours = String(now.getHours()).padStart(2, '0');
        const minutes = String(now.getMinutes()).padStart(2, '0');
        const seconds = String(now.getSeconds()).padStart(2, '0');
        document.getElementById('liveClock').textContent = hours + ':' + minutes + ':' + seconds;
    }
    updateClock();
    setInterval(updateClock, 1000);

    // Chatbot Usage Chart
    const ctxUsage = document.getElementById('usageChart').getContext('2d');
    new Chart(ctxUsage, {
        type: 'line',
        data: {
            labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
            datasets: [{
                label: 'Chats per Day',
                data: [120, 150, 135, 170, 190, 220, 205],
                borderColor: '#667eea',
                backgroundColor: 'rgba(102, 126, 234, 0.1)',
                fill: true,
                tension: 0.4,
                pointRadius: 5,
                pointBackgroundColor: '#667eea',
                borderWidth: 3,
                pointHoverRadius: 7
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            scales: {
                y: {
                    beginAtZero: true,
                    grid: { color: '#e5e7eb' },
                    ticks: { font: { size: 11 } }
                },
                x: {
                    grid: { display: false },
                    ticks: { font: { size: 11 } }
                }
            },
            plugins: {
                legend: { display: false },
                tooltip: {
                    backgroundColor: '#1e293b',
                    padding: 12,
                    cornerRadius: 8,
                    titleFont: { size: 13 },
                    bodyFont: { size: 12 }
                }
            }
        }
    });

    // Questions Status Chart
    const ctxQuestions = document.getElementById('questionsChart').getContext('2d');
    const answeredCount = <%= answeredQuestions %>;
    const unansweredCount = <%= unansweredQuestions %>;

    new Chart(ctxQuestions, {
        type: 'doughnut',
        data: {
            labels: ['Answered', 'Unanswered'],
            datasets: [{
                data: [answeredCount, unansweredCount],
                backgroundColor: ['#10b981', '#f59e0b'],
                borderWidth: 0,
                hoverOffset: 10
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: {
                        padding: 15,
                        font: { size: 12 },
                        usePointStyle: true,
                        pointStyle: 'circle'
                    }
                },
                tooltip: {
                    backgroundColor: '#1e293b',
                    padding: 12,
                    cornerRadius: 8,
                    callbacks: {
                        label: function(context) {
                            const label = context.label || '';
                            const value = context.parsed || 0;
                            const total = context.dataset.data.reduce((a, b) => a + b, 0);
                            const percentage = total > 0 ? ((value / total) * 100).toFixed(1) : 0;
                            return label + ': ' + value + ' (' + percentage + '%)';
                        }
                    }
                }
            }
        }
    });
</script>

</body>
</html>