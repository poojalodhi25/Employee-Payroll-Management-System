<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Admin Login</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet" />
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #5947ff, #d084ff);
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .login-box {
      width: 500px;
      height:400px;
      background: rgba(255, 255, 255, 0.2);
      border-radius: 20px;
      padding: 40px 30px;
      backdrop-filter: blur(16px);
      box-shadow: 0 8px 32px rgba(0, 0, 0, 0.2);
      text-align: center;
    }

    .login-box h2 {
      margin-bottom: 25px;
      font-weight: 600;
      color: #fff;
    }

    .form-control {
      width: 100%;
      padding: 12px 15px;
      margin-bottom: 25px;
      border: none;
      border-radius: 12px;
      background-color: rgba(255, 255, 255, 0.3);
      color: #fff;
      font-size: 1rem;
      outline: none;
    }

    .form-control::placeholder {
      color: #ddd;
    }

    .btn {
      width: 95%;
      padding: 12px;
      background-color: #ffffff;
      color: #5a47d8;
      font-weight: 600;
      border: none;
      border-radius: 12px;
      cursor: pointer;
      transition: all 0.3s ease-in-out;
    }

    .btn:hover {
      background-color: #f1f1f1;
      transform: scale(1.02);
    }

    .message {
      margin-top: 15px;
      color: red;
    }

    .alt-link {
      margin-top: 15px;
    }

    .alt-link a {
      color: #fff;
      font-size: 0.9rem;
      text-decoration: underline;
    }

    .alt-link a:hover {
      color: #000;
    }
    
    
  </style>
</head>
<body>

  <div class="login-box">
    <h2>Admin Login</h2>
    <form action="adminLogin" method="post">
      <input type="text" name="username" placeholder="Username" class="form-control" required />
      <input type="password" name="password" placeholder="Password" class="form-control" required />
      <button type="submit" class="btn">Login</button>
    </form>

    <div class="alt-link">
      <!-- Optional: <a href="adminRegister.jsp">Don't have an account? Register</a> -->
    </div>
  </div>

</body>
</html>
