<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admin Reports</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet"/>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            color: #1e293b;
        }

        .content-with-sidebar {
            padding-left: 240px;
            padding-top: 90px;
            padding-right: 30px;
            padding-bottom: 40px;
        }

        .container {
            max-width: 1200px;
        }

        /* Header Section */
        .header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            text-align: center;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .header h2 {
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 8px;
            font-size: 2rem;
        }

        .header p {
            color: #64748b;
            font-size: 1rem;
            margin: 0;
        }

        /* Stats Bar */
        .stats-bar {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 30px;
        }

        .stat-item {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            gap: 15px;
            transition: all 0.3s ease;
        }

        .stat-item:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 48px rgba(0, 0, 0, 0.15);
        }

        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        .stat-content h4 {
            font-size: 1.5rem;
            font-weight: 800;
            margin: 0;
            color: #1e293b;
        }

        .stat-content p {
            font-size: 0.85rem;
            color: #64748b;
            margin: 0;
        }

        /* Report Cards Grid */
        .row.g-4 > [class*="col-"] {
            display: flex;
        }

        .report-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            padding: 30px;
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
            width: 100%;
            text-align: center;
            overflow: hidden;
            border: 1px solid rgba(255, 255, 255, 0.2);
            position: relative;
        }

        .report-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--card-color-1), var(--card-color-2));
        }

        .report-card.blue { --card-color-1: #3b82f6; --card-color-2: #8b5cf6; }
        .report-card.green { --card-color-1: #10b981; --card-color-2: #06b6d4; }
        .report-card.purple { --card-color-1: #8b5cf6; --card-color-2: #ec4899; }
        .report-card.orange { --card-color-1: #f59e0b; --card-color-2: #ef4444; }

        .report-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
        }

        /* Report Logo */
        .report-logo {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            margin: 0 auto 20px auto;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, var(--card-color-1), var(--card-color-2));
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
            position: relative;
            animation: float 3s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .report-logo i {
            font-size: 40px;
            color: white;
        }

        .report-logo::after {
            content: '';
            position: absolute;
            inset: -5px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--card-color-1), var(--card-color-2));
            opacity: 0.2;
            filter: blur(10px);
            z-index: -1;
        }

        /* Report Content */
        h5 {
            font-weight: 700;
            margin-bottom: 10px;
            color: #1e293b;
            font-size: 1.3rem;
        }

        .text-muted {
            color: #64748b !important;
            font-size: 0.95rem;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        /* Report Actions */
        .report-actions {
            margin-top: auto;
            display: flex;
            gap: 10px;
            justify-content: center;
        }

        .btn-download {
            border-radius: 12px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 12px 24px;
            background: linear-gradient(135deg, var(--card-color-1), var(--card-color-2));
            color: white;
            border: none;
            transition: all 0.3s ease;
            text-decoration: none;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
            font-size: 0.95rem;
        }

        .btn-download:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2);
            color: white;
        }

        .btn-download i {
            font-size: 1.1rem;
        }

        /* Badge for card stats */
        .report-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: rgba(255, 255, 255, 0.9);
            color: var(--card-color-1);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 700;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        /* Quick Info Section */
        .quick-info {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 16px;
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .quick-info i {
            font-size: 2rem;
            color: #667eea;
        }

        .quick-info-content h6 {
            margin: 0;
            font-weight: 700;
            color: #1e293b;
        }

        .quick-info-content p {
            margin: 0;
            color: #64748b;
            font-size: 0.9rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .content-with-sidebar {
                padding-left: 20px;
                padding-right: 20px;
                padding-top: 70px;
            }

            .header h2 {
                font-size: 1.5rem;
            }

            .stats-bar {
                grid-template-columns: 1fr;
            }

            .report-logo {
                width: 70px;
                height: 70px;
            }

            .report-logo i {
                font-size: 30px;
            }

            h5 {
                font-size: 1.1rem;
            }
        }
    </style>
</head>
<body>
<jsp:include page="adminNav.jsp" />

<div class="content-with-sidebar">
    <div class="container">
        <!-- Header -->
        <div class="header">
            <h2>📊 Admin Reports Dashboard</h2>
            <p>Generate and download comprehensive reports in PDF format</p>
        </div>

        <!-- Quick Info -->
        <div class="quick-info">
            <i class="bi bi-info-circle-fill"></i>
            <div class="quick-info-content">
                <h6>📌 Quick Tip</h6>
                <p>Click on any report card below to generate and download the latest data. All reports are generated in real-time.</p>
            </div>
        </div>

        <!-- Report Cards Grid -->
        <div class="row g-4">
            <!-- Report 1 -->
            <div class="col-md-6 col-lg-6">
                <div class="report-card blue">
                    <span class="report-badge">NEW</span>
                    <div class="report-logo">
                        <i class="bi bi-people-fill"></i>
                    </div>
                    <h5>User Registrations</h5>
                    <p class="text-muted">Complete list of registered users with detailed information including contact details and registration dates.</p>
                    <div class="report-actions">
                        <a href="aduserReport.jsp" class="btn-download">
                            <i class="bi bi-file-earmark-pdf"></i>
                            Download Report
                        </a>
                    </div>
                </div>
            </div>

            <!-- Report 2 -->
            <div class="col-md-6 col-lg-6">
                <div class="report-card green">
                    <span class="report-badge">LIVE</span>
                    <div class="report-logo">
                        <i class="bi bi-chat-dots-fill"></i>
                    </div>
                    <h5>Chat History</h5>
                    <p class="text-muted">Comprehensive chatbot conversation logs with timestamps, user queries, and bot responses for analysis.</p>
                    <div class="report-actions">
                        <a href="chathistory.jsp" class="btn-download">
                            <i class="bi bi-file-earmark-pdf"></i>
                            Download Report
                        </a>
                    </div>
                </div>
            </div>

            <!-- Report 3 -->
            <div class="col-md-6 col-lg-6">
                <div class="report-card purple">
                    <span class="report-badge">HOT</span>
                    <div class="report-logo">
                        <i class="bi bi-emoji-smile-fill"></i>
                    </div>
                    <h5>Feedback Reports</h5>
                    <p class="text-muted">Detailed summary of user ratings, feedback comments, and satisfaction metrics to improve service quality.</p>
                    <div class="report-actions">
                        <a href="adfeedbackreport.jsp" class="btn-download">
                            <i class="bi bi-file-earmark-pdf"></i>
                            Download Report
                        </a>
                    </div>
                </div>
            </div>

            <!-- Report 4 -->
            <div class="col-md-6 col-lg-6">
                <div class="report-card orange">
                    <span class="report-badge">ALERT</span>
                    <div class="report-logo">
                        <i class="bi bi-question-circle-fill"></i>
                    </div>
                    <h5>Unanswered Questions</h5>
                    <p class="text-muted">List of queries that the chatbot couldn't handle, helping identify gaps in the knowledge base.</p>
                    <div class="report-actions">
                        <a href="unanswereduser.jsp" class="btn-download">
                            <i class="bi bi-file-earmark-pdf"></i>
                            Download Report
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>