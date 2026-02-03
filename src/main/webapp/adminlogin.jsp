<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Admin Login</title>

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body {
      background: #fff7ed;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }
    .admin-box {
      width: 350px;
      padding: 2rem;
      background: white;
      border-radius: 15px;
      box-shadow: 0 6px 15px rgba(0,0,0,0.1);
    }
  </style>
</head>

<body>

<div class="admin-box">
  <h3 class="text-center">Admin Login</h3>

  <form action="lcheck" method="post">
    <div class="mb-3">
      <label class="form-label">Admin Username</label>
      <input type="text" name="email" class="form-control" placeholder="Enter username" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Admin Password</label>
      <input type="password" name="password" class="form-control" placeholder="Enter password" required>
    </div>

    <button class="btn btn-warning w-100">Login</button>

    <div class="text-center mt-3">
      <a href="login.jsp">Back to User Login</a>
    </div>
  </form>
</div>

</body>
</html>
