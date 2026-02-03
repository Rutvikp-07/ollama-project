<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Feedback</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

  <style>

    /* Professional gradient background */
    body {
      background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
      min-height: 100vh;
      margin: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      font-family: 'Inter', sans-serif;
      overflow-x: hidden;
      padding-top: 90px;
      position: relative;
    }

    /* Elegant animated circles */
    .circle {
      position: absolute;
      border-radius: 50%;
      filter: blur(60px);
      opacity: 0.2;
      animation: float 8s ease-in-out infinite;
    }

    .c1 {
      width: 300px;
      height: 300px;
      background: linear-gradient(135deg, #667eea, #764ba2);
      top: -100px;
      left: -100px;
      animation-delay: 0s;
    }

    .c2 {
      width: 250px;
      height: 250px;
      background: linear-gradient(135deg, #4facfe, #00f2fe);
      bottom: -80px;
      right: -80px;
      animation-delay: 2s;
    }

    .c3 {
      width: 200px;
      height: 200px;
      background: linear-gradient(135deg, #43e97b, #38f9d7);
      top: 50%;
      right: 10%;
      animation-delay: 4s;
    }

    @keyframes float {
      0%, 100% { transform: translateY(0px) scale(1); }
      50% { transform: translateY(-30px) scale(1.1); }
    }

    /* Premium feedback card */
    .feedback-card {
      width: 100%;
      max-width: 520px;
      background: white;
      border-radius: 20px;
      border: 1px solid rgba(0, 0, 0, 0.06);
      backdrop-filter: blur(10px);
      box-shadow: 0 20px 60px rgba(0, 0, 0, 0.12);
      padding: 48px 40px;
      position: relative;
      z-index: 10;
      animation: slideUp 0.6s ease-out;
    }

    @keyframes slideUp {
      from {
        opacity: 0;
        transform: translateY(30px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    /* Form inputs with focus states */
    .form-control, .form-select {
      border-radius: 12px;
      background: #f8fafc;
      border: 2px solid #e2e8f0;
      padding: 14px 18px;
      font-size: 1rem;
      font-weight: 500;
      color: #334155;
      transition: all 0.3s ease;
    }

    .form-control::placeholder {
      color: #94a3b8;
      font-weight: 400;
    }

    .form-control:focus, .form-select:focus {
      border-color: #667eea;
      background: white;
      box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
      outline: none;
    }

    .form-control:hover, .form-select:hover {
      border-color: #cbd5e1;
    }

    /* Labels */
    .form-label {
      font-weight: 600;
      color: #334155;
      margin-bottom: 10px;
      font-size: 0.95rem;
    }

    /* Header with icon */
    h3 {
      text-align: center;
      font-weight: 800;
      margin-bottom: 12px;
      color: #1e293b;
      font-size: 2rem;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 12px;
    }

    .feedback-subtitle {
      text-align: center;
      color: #64748b;
      font-size: 1rem;
      font-weight: 500;
      margin-bottom: 32px;
    }

    /* Premium gradient button */
    .btn-custom {
      background: linear-gradient(135deg, #667eea, #764ba2);
      color: white;
      font-weight: 700;
      border-radius: 12px;
      padding: 16px;
      transition: all 0.3s ease;
      border: none;
      box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
      font-size: 1.05rem;
      cursor: pointer;
    }

    .btn-custom:hover {
      background: linear-gradient(135deg, #5a6fd8, #6a3f92);
      box-shadow: 0 6px 25px rgba(102, 126, 234, 0.4);
      transform: translateY(-2px);
      color: white;
    }

    .btn-custom:active {
      transform: translateY(0);
    }

    /* Back button */
    .back-btn {
      background: #f8fafc;
      color: #334155;
      border-radius: 12px;
      padding: 14px;
      text-align: center;
      font-weight: 600;
      transition: all 0.3s ease;
      text-decoration: none;
      display: block;
      border: 2px solid #e2e8f0;
    }

    .back-btn:hover {
      background: white;
      color: #667eea;
      border-color: #667eea;
      transform: translateY(-2px);
      box-shadow: 0 4px 12px rgba(102, 126, 234, 0.1);
    }

    /* Star rating visual enhancement */
    .form-select option {
      padding: 12px;
      font-weight: 500;
    }

    /* Textarea specific styles */
    textarea.form-control {
      resize: vertical;
      min-height: 120px;
    }

    /* Form group spacing */
    .mb-3 {
      margin-bottom: 24px !important;
    }

    /* Responsive adjustments */
    @media (max-width: 576px) {
      .feedback-card {
        padding: 36px 28px;
        margin: 20px;
      }

      h3 {
        font-size: 1.6rem;
      }

      .form-control, .form-select {
        padding: 12px 16px;
      }
    }

    /* Add input animation on focus */
    .form-control:focus, .form-select:focus {
      animation: inputPulse 0.3s ease;
    }

    @keyframes inputPulse {
      0% { transform: scale(1); }
      50% { transform: scale(1.01); }
      100% { transform: scale(1); }
    }

    /* Add loading state for submit button */
    .btn-custom:active {
      animation: buttonPress 0.2s ease;
    }

    @keyframes buttonPress {
      0% { transform: scale(1); }
      50% { transform: scale(0.98); }
      100% { transform: scale(1); }
    }

  </style>
</head>

<body>

<!-- Elegant floating circles -->
<div class="circle c1"></div>
<div class="circle c2"></div>
<div class="circle c3"></div>

<%@ include file="navbar.jsp" %>

<div class="feedback-card">

  <h3>💬 Your Feedback</h3>
  <p class="feedback-subtitle">We'd love to hear from you</p>

  <form action="feedinsert" method="post">

    <div class="mb-3">
      <label class="form-label">Your Name</label>
      <input type="text" class="form-control" name="name" placeholder="Enter your name" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Email Address</label>
      <input type="email" class="form-control" name="email" placeholder="Enter your email" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Rate Us</label>
      <select class="form-select" name="rating" required>
        <option selected disabled>Choose your rating...</option>
        <option>⭐ Poor</option>
        <option>⭐⭐ Fair</option>
        <option>⭐⭐⭐ Good</option>
        <option>⭐⭐⭐⭐ Very Good</option>
        <option>⭐⭐⭐⭐⭐ Excellent</option>
      </select>
    </div>

    <div class="mb-3">
      <label class="form-label">Your Feedback</label>
      <textarea class="form-control" name="msg" rows="4" placeholder="Share your thoughts with us..." required></textarea>
    </div>

    <div class="d-grid">
      <button type="submit" class="btn-custom">Submit Feedback</button>
    </div>

    <div class="d-grid mt-3">
      <a href="index.jsp" class="back-btn">← Back to Home</a>
    </div>

  </form>
</div>

<script>
  // Add smooth scroll effect
  document.addEventListener('DOMContentLoaded', function() {
    const inputs = document.querySelectorAll('.form-control, .form-select');

    inputs.forEach(input => {
      input.addEventListener('focus', function() {
        this.parentElement.style.transform = 'scale(1.01)';
      });

      input.addEventListener('blur', function() {
        this.parentElement.style.transform = 'scale(1)';
      });
    });
  });

  // Add form submission animation
  document.querySelector('form').addEventListener('submit', function(e) {
    const btn = this.querySelector('.btn-custom');
    btn.innerHTML = 'Submitting...';
    btn.style.opacity = '0.7';
  });
</script>

</body>
</html>