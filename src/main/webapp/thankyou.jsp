<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Thank You</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #74ebd5 0%, #9face6 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .box {
            background: #fff;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            text-align: center;
            width: 420px;
            animation: fadeIn 1s ease-in-out;
        }
        .icon {
            font-size: 60px;
            color: #4a6fa5;
            margin-bottom: 15px;
        }
        h2 {
            color: #333;
            margin-bottom: 10px;
        }
        p {
            color: #555;
            margin-bottom: 25px;
        }
        .btn-group {
            display: flex;
            justify-content: center;
            gap: 15px;
        }
        a.button {
            padding: 12px 25px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }
        a.home {
            background: #4a6fa5;
            color: #fff;
        }
        a.home:hover {
            background: #34527a;
        }
        a.feedback {
            background: #00c9a7;
            color: #fff;
        }
        a.feedback:hover {
            background: #009e82;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.9); }
            to { opacity: 1; transform: scale(1); }
        }
    </style>
</head>
<body>
<div class="box">
    <div class="icon">✅</div>
    <h2>Thank You for Your Feedback!</h2>
    <p>Your opinion helps us improve and serve you better.</p>

    <div class="btn-group">
        <a href="index.jsp" class="button home">🏠 Go Home</a>
        <a href="feedback.jsp" class="button feedback">➕ Give More Feedback</a>
    </div>
</div>
</body>
</html>
