<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Employee</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #e0eafc, #cfdef3);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .form-container {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            padding: 40px 35px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 500px;
            text-align: center;
        }

        .form-title {
            font-size: 30px;
            color: #d63031;
            margin-bottom: 30px;
            font-weight: 600;
        }

        .form-group {
            margin-bottom: 25px;
            text-align: left;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #2d3436;
            font-weight: 500;
            font-size: 15px;
        }

        input[type="text"] {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #ff7675;
            border-radius: 10px;
            font-size: 16px;
            background-color: #fffbea;
            transition: 0.3s;
        }

        input[type="text"]:focus {
            outline: none;
            border-color: #e17055;
            box-shadow: 0 0 5px rgba(231, 76, 60, 0.2);
        }

        .submit-btn {
            width: 100%;
            background: linear-gradient(to right, #ff4b2b, #ff416c);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 12px;
            font-size: 17px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .submit-btn:hover {
            transform: scale(1.03);
            box-shadow: 0 12px 25px rgba(255, 65, 108, 0.3);
        }

        .submit-btn:active {
            transform: scale(1);
        }

        @media (max-width: 600px) {
            .form-container {
                padding: 30px 25px;
            }

            .form-title {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h1 class="form-title">🗑️ Delete Employee</h1>
        
        <form action="deleteEmployee" method="post">
            <div class="form-group">
                <label for="id">Enter Employee ID to Delete *</label>
                <input type="text" id="id" name="id" required>
            </div>
            
            <button type="submit" class="submit-btn">Delete Employee</button>
        </form>
    </div>
</body>
</html>
