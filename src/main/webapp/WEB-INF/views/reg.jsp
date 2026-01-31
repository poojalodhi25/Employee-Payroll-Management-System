<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Register - EmployeeMgmt</title>
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap"
	rel="stylesheet" />
<style>
body {
	font-family: 'Poppins', sans-serif;
	background: #f4f6f9;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
}

.form-container {
	background: white;
	padding: 40px;
	border-radius: 15px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
	width: 400px;
}

h2 {
	text-align: center;
	margin-bottom: 25px;
	color: #2c3e50;
}

label {
	font-weight: 500;
}

input[type="text"], input[type="email"], input[type="password"] {
	width: 100%;
	padding: 10px;
	margin-top: 5px;
	margin-bottom: 20px;
	border-radius: 8px;
	border: 1px solid #ccc;
	font-size: 1rem;
}

input[type="submit"] {
	width: 100%;
	padding: 12px;
	background-color: #27ae60;
	color: white;
	font-weight: bold;
	border: none;
	border-radius: 8px;
	cursor: pointer;
}

input[type="submit"]:hover {
	background-color: #1e8449;
}

.switch {
	margin-top: 15px;
	text-align: center;
}

.switch a {
	color: #3498db;
	text-decoration: none;
}
</style>
</head>
<body>



	<div class="form-container">
		<h2>Welcome to Employee Mgmt System</h2>
		<h2>Register here</h2>
		<form action="adduser" method="post">
			Username<input type="text" name="email"><br> <br>
			Password<input type="password" name="password"><br> <br>
			<input type="submit" value="Login Here">

		</form>
		<div class="switch">
			Already registered? <a href="index">Login here</a>
		</div>
	</div>
</body>
</html>
