<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>College Inquiry Chatbot - About</title>

  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  <style>
    /* Reset unwanted body margin coming from navbar */
    body {
      margin: 0;
      padding: 0;
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: #222;
      overflow-x: hidden;
      position: relative;
    }

    /* Animated chat bubbles background */
    .chat-bubble-bg {
      position: absolute;
      border-radius: 20px;
      background: rgba(255, 255, 255, 0.08);
      backdrop-filter: blur(10px);
      animation: float-bubble 10s ease-in-out infinite;
    }

    .bubble-bg-1 {
      width: 200px;
      height: 150px;
      top: 10%;
      left: 5%;
      animation-delay: 0s;
    }

    .bubble-bg-2 {
      width: 180px;
      height: 130px;
      top: 50%;
      right: 8%;
      animation-delay: 3s;
    }

    .bubble-bg-3 {
      width: 160px;
      height: 120px;
      bottom: 15%;
      left: 12%;
      animation-delay: 6s;
    }

    .bubble-bg-4 {
      width: 140px;
      height: 110px;
      top: 30%;
      right: 20%;
      animation-delay: 9s;
    }

    @keyframes float-bubble {
      0%, 100% { transform: translateY(0px) rotate(0deg); opacity: 0.3; }
      50% { transform: translateY(-40px) rotate(5deg); opacity: 0.6; }
    }

    /* Adjust space under navbar */
    .page-wrapper {
      margin-top: 140px;
      position: relative;
      z-index: 5;
    }

    .container {
      max-width: 1100px;
      margin: auto;
      padding: 50px 20px;
      text-align: center;
    }

    /* Hero Section - Chat style */
    .hero {
      margin-bottom: 50px;
      animation: fadeIn 1.5s ease-in-out;
      background: rgba(255, 255, 255, 0.98);
      border-radius: 24px;
      padding: 50px 40px;
      box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2);
      border: 2px solid rgba(255, 255, 255, 0.3);
      backdrop-filter: blur(10px);
      position: relative;
    }

    /* Bot mascot at top */
    .bot-mascot {
      width: 90px;
      height: 90px;
      background: linear-gradient(135deg, #667eea, #764ba2);
      border-radius: 50%;
      margin: 0 auto 25px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 45px;
      box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
      animation: bounce 2s ease-in-out infinite;
    }

    @keyframes bounce {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }

    .hero h2 {
      font-size: 0.95rem;
      color: #667eea;
      letter-spacing: 3px;
      margin-bottom: 10px;
      text-transform: uppercase;
      font-weight: 700;
    }

    .hero h1 {
      font-size: 2.8rem;
      margin: 10px 0 20px;
      color: #1d1d1d;
      font-weight: 800;
      background: linear-gradient(135deg, #667eea, #764ba2);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .hero p {
      font-size: 1.05rem;
      color: #4b5563;
      max-width: 750px;
      margin: 15px auto;
      line-height: 1.8;
    }

    /* Message bubble decoration */
    .message-decoration {
      display: inline-flex;
      gap: 8px;
      margin-top: 20px;
    }

    .message-decoration span {
      width: 14px;
      height: 14px;
      border-radius: 50%;
      background: #667eea;
      animation: typing-dot 1.4s infinite;
    }

    .message-decoration span:nth-child(2) {
      animation-delay: 0.2s;
    }

    .message-decoration span:nth-child(3) {
      animation-delay: 0.4s;
    }

    @keyframes typing-dot {
      0%, 60%, 100% { transform: scale(1); opacity: 0.5; }
      30% { transform: scale(1.3); opacity: 1; }
    }

    /* Features Section - Chat cards */
    .features {
      display: flex;
      justify-content: center;
      gap: 25px;
      flex-wrap: wrap;
      margin-top: 40px;
    }

    .feature {
      flex: 1 1 240px;
      background: rgba(255, 255, 255, 0.98);
      border-radius: 20px;
      padding: 30px 25px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
      transition: all 0.4s ease;
      cursor: pointer;
      border: 2px solid rgba(255, 255, 255, 0.3);
      backdrop-filter: blur(10px);
      position: relative;
      overflow: hidden;
    }

    .feature::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 4px;
      background: linear-gradient(90deg, #667eea, #764ba2);
      transform: scaleX(0);
      transition: transform 0.4s ease;
    }

    .feature:hover::before {
      transform: scaleX(1);
    }

    .feature:hover {
      transform: translateY(-12px) scale(1.05);
      box-shadow: 0 15px 40px rgba(102, 126, 234, 0.3);
    }

    .feature i {
      font-size: 45px;
      background: linear-gradient(135deg, #667eea, #764ba2);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
      margin-bottom: 18px;
      transition: transform 0.3s;
    }

    .feature:hover i {
      transform: scale(1.2) rotate(5deg);
    }

    .feature h3 {
      font-size: 19px;
      margin-bottom: 12px;
      color: #1d1d1d;
      font-weight: 700;
    }

    .feature p {
      font-size: 14px;
      color: #6b7280;
      line-height: 1.6;
    }

    /* Animation */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(30px); }
      to { opacity: 1; transform: translateY(0); }
    }

  </style>
</head>

<body>

<!-- Floating chat bubbles background -->
<div class="chat-bubble-bg bubble-bg-1"></div>
<div class="chat-bubble-bg bubble-bg-2"></div>
<div class="chat-bubble-bg bubble-bg-3"></div>
<div class="chat-bubble-bg bubble-bg-4"></div>

<!-- Include navbar here (TOP of body) -->
<%@ include file="navbar.jsp" %>

<!-- Corrected wrapper to prevent overlapping -->
<div class="page-wrapper">

  <div class="container">

    <!-- Hero Section -->
    <div class="hero">
      <!-- Bot Mascot -->
      <div class="bot-mascot">🤖</div>

      <h2>ABOUT</h2>
      <h1>COLLEGE INQUIRY CHATBOT</h1>

      <p>
        DISHA is your smart assistant for everything related to our college. Whether you're curious about
        admissions, courses, fees, hostel details, or faculty, this chatbot is here 24/7 to guide you.
      </p>

      <p>
        Powered by advanced AI, it gives accurate, real-time responses to your queries, making the admission
        process easier, faster, and more interactive.
      </p>

      <p>
        FutureEdge isn't just a chatbot — it's your first step toward a smarter college journey.
      </p>

      <!-- Typing indicator decoration -->
      <div class="message-decoration">
        <span></span>
        <span></span>
        <span></span>
      </div>
    </div>

    <!-- Features Section -->
    <div class="features">
      <div class="feature">
        <i class="fas fa-clock"></i>
        <h3>Real-time Answers</h3>
        <p>Get instant responses to all college-related queries.</p>
      </div>

      <div class="feature">
        <i class="fas fa-calendar-alt"></i>
        <h3>24/7 Availability</h3>
        <p>Always available to help, no matter the time.</p>
      </div>

      <div class="feature">
        <i class="fas fa-mobile-alt"></i>
        <h3>User-Friendly</h3>
        <p>Optimized for mobile and desktop users alike.</p>
      </div>

      <div class="feature">
        <i class="fas fa-users"></i>
        <h3>For Students & Parents</h3>
        <p>Designed with both prospective students and parents in mind.</p>
      </div>
    </div>

  </div>

</div>

</body>
</html>