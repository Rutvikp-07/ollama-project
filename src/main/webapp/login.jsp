<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        /* Chatbot-inspired gradient background */
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Poppins', sans-serif;
            padding-top: 90px;
            overflow: hidden;
            position: relative;
        }

        /* Animated chat bubbles floating in background */
        .chat-bubble {
            position: absolute;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            backdrop-filter: blur(10px);
            animation: float-bubble 8s ease-in-out infinite;
        }

        .bubble1 {
            width: 80px;
            height: 60px;
            top: 15%;
            left: 10%;
            animation-delay: 0s;
        }

        .bubble2 {
            width: 100px;
            height: 70px;
            top: 60%;
            right: 15%;
            animation-delay: 2s;
        }

        .bubble3 {
            width: 90px;
            height: 65px;
            bottom: 20%;
            left: 20%;
            animation-delay: 4s;
        }

        .bubble4 {
            width: 70px;
            height: 55px;
            top: 40%;
            right: 25%;
            animation-delay: 6s;
        }

        @keyframes float-bubble {
            0%, 100% { transform: translateY(0px) rotate(0deg); opacity: 0.3; }
            50% { transform: translateY(-30px) rotate(5deg); opacity: 0.5; }
        }

        /* Message dots animation */
        .typing-indicator {
            position: absolute;
            top: -60px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 8px;
            align-items: center;
        }

        .typing-indicator span {
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.8);
            animation: typing-dot 1.4s infinite;
        }

        .typing-indicator span:nth-child(2) {
            animation-delay: 0.2s;
        }

        .typing-indicator span:nth-child(3) {
            animation-delay: 0.4s;
        }

        @keyframes typing-dot {
            0%, 60%, 100% { transform: translateY(0); opacity: 0.7; }
            30% { transform: translateY(-10px); opacity: 1; }
        }

        /* Login card styled like a chat interface */
        .container-box {
            width: 420px;
            background: rgba(255, 255, 255, 0.98);
            border-radius: 24px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
            padding: 45px 40px;
            position: relative;
            z-index: 10;
        }

        /* Chat bot icon at top */
        .bot-icon {
            width: 70px;
            height: 70px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 50%;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 35px;
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        }

        h3 {
            font-weight: 700;
            color: #1f2937;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #6b7280;
            font-size: 14px;
            margin-bottom: 25px;
            text-align: center;
        }

        /* Chat-style inputs */
        .form-control {
            border-radius: 14px;
            background: #f9fafb;
            border: 2px solid #e5e7eb;
            padding: 0.9rem 1.1rem;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.15);
            background: white;
        }

        .form-label {
            font-weight: 600;
            color: #374151;
            margin-bottom: 8px;
            font-size: 14px;
        }

        /* Chatbot gradient button */
        .btn-custom {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 14px;
            padding: 0.95rem;
            border: none;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
        }

        .btn-custom:hover {
            background: linear-gradient(135deg, #5568d3, #6a3f8f);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.5);
            transform: translateY(-2px);
        }

        /* Error message styled like chat bubble */
        .error-bubble {
            background: #fee2e2;
            border-left: 4px solid #ef4444;
            color: #991b1b;
            padding: 12px 16px;
            border-radius: 12px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        a {
            text-decoration: none;
            color: #667eea;
            font-weight: 600;
            transition: color 0.2s;
        }

        a:hover {
            color: #764ba2;
            text-decoration: none;
        }

    </style>
</head>

<body>

<!-- Floating chat bubbles -->
<div class="chat-bubble bubble1"></div>
<div class="chat-bubble bubble2"></div>
<div class="chat-bubble bubble3"></div>
<div class="chat-bubble bubble4"></div>

<%@ include file="navbar.jsp" %>

<div class="container-box">

    <!-- Typing indicator animation -->
    <div class="typing-indicator">
        <span></span>
        <span></span>
        <span></span>
    </div>

    <!-- Bot Icon -->
    <div class="bot-icon">💬</div>

    <h3 class="text-center">Welcome Back!</h3>
    <p class="subtitle">Login to continue your conversation</p>

    <%
        String error = request.getParameter("error");
        if ("invalid".equals(error)) {
    %>
    <div class="error-bubble">
        ⚠️ Invalid Email or Password! Please try again.
    </div>
    <% } %>

    <form action="lcheck" method="post">
        <div class="mb-3">
            <label class="form-label">Email / Admin Username</label>
            <input type="text" name="email" class="form-control" placeholder="Enter email or username" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter password" required>
        </div>

        <button type="submit" class="btn btn-custom w-100">Login</button>

        <div class="text-center mt-3">
            <a href="registration.jsp">Create New Account</a>
        </div>
    </form>

</div>

</body>
</html>