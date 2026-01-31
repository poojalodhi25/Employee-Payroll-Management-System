<%@ page contentType="text/html;charset=UTF-8" %>

<html>
<head>
    <title>Admin Registration</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #74ebd5, #9face6);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .register-box {
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            width: 350px;
        }
        .register-box h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }
        .form-control {
            width: 100%;
            padding: 10px 15px;
            margin: 10px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
        }
        .btn {
            width: 100%;
            padding: 12px;
            background-color: #ff6f61;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #ff4d3a;
        }
        .message {
            text-align: center;
            margin-top: 10px;
        }
        .success { color: green; }
        .error { color: red; }
        .alt-link {
            text-align: center;
            margin-top: 10px;
        }
    </style>
</head>
<body>
<div class="register-box">
    <h2>Register Admin</h2>
    <form action="adminRegister" method="post">
        <input type="text" name="username" placeholder="Username" class="form-control" required>
        <input type="password" name="password" placeholder="Password" class="form-control" required>
        <button type="submit" class="btn">Register</button>
    </form>

  

    <div class="alt-link">
        <a href="adminLogin">Already registered? Login</a>
    </div>
</div>
</body>
</html>
