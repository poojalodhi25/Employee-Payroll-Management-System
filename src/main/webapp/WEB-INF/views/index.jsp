<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Login - Employee Management System</title>
  <link href="https://fonts.googleapis.com/css2?family=Segoe+UI:wght@400;600&display=swap" rel="stylesheet"/>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #5947ff, #d084ff);
      color: #fff;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      overflow: hidden;
    }

    .login-box {
      background: rgba(255, 255, 255, 0.12);
      backdrop-filter: blur(15px);
      border-radius: 20px;
      padding: 40px;
      width: 380px;
      box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
      transition: transform 0.4s ease;
      text-align: center;
    }

    .login-box:hover {
      transform: rotateY(6deg) translateY(-5px) scale(1.02);
    }

    .logo-img {
      width: 75px;
      height: 80px;
      margin-bottom: 13px;
      border-radius: 50%;
      object-fit: cover;
      box-shadow: 0 0 10px rgba(0,0,0,0.2);
      background-color: #fff;
    }

    .login-box h2 {
      margin-bottom: 30px;
      color: #ffffff;
      text-shadow: 0 2px 6px rgba(0, 0, 0, 0.3);
    }

    label {
      display: block;
      margin-bottom: 8px;
      font-weight: 600;
      color: #ffffffdd;
      text-align: left;
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 12px;
      margin-bottom: 20px;
      border: none;
      border-radius: 10px;
      background: #f0f3f9;
      font-size: 1rem;
      color: #333;
      transition: 0.3s;
      box-shadow: inset 2px 2px 8px #bebebe, inset -2px -2px 8px #ffffff;
    }

    input[type="text"]:focus,
    input[type="password"]:focus {
      outline: none;
      background: #ffffff;
      box-shadow: 0 0 0 2px #a084ff55;
    }

    input[type="submit"] {
      width: 100%;
      padding: 12px;
      background: linear-gradient(to right, #4f4fff, #d084ff);
      color: white;
      font-weight: bold;
      border: none;
      border-radius: 10px;
      cursor: pointer;
      font-size: 1rem;
      box-shadow: 0 4px 10px rgba(0,0,0,0.2);
      transition: all 0.3s ease;
    }

    input[type="submit"]:hover {
      transform: scale(1.05);
      background: linear-gradient(to right, #d084ff, #4f4fff);
      box-shadow: 0 6px 15px rgba(0,0,0,0.25);
    }

    .switch {
      text-align: center;
      margin-top: 15px;
    }

    .switch a {
      color: #ffffff;
      text-decoration: underline;
      transition: color 0.3s ease;
    }

    .switch a:hover {
      color: #ffeaa7;
    }

    @media (max-width: 500px) {
      .login-box {
        width: 90%;
        padding: 30px;
      }
    }
  </style>
</head>
<body>
  <div class="login-box">
    <!-- Replace with your actual logo image -->
    <img src="images/login_image.jpg" alt="EMS Logo" class="logo-img" />
    
    <h2>Employee Management System</h2>
    <form action="checkuser" method="post">
      <label for="email">Email</label>
      <input type="text" id="email" name="email" placeholder="Enter your email" required>

      <label for="password">Password</label>
      <input type="password" id="password" name="password" placeholder="Enter your password" required>

      <input type="submit" value="Login">
    </form>
    <div class="switch">
      <p>Don't have an account? <a href="signup.jsp">Sign up</a></p>
    </div>
  </div>
</body>
</html>
