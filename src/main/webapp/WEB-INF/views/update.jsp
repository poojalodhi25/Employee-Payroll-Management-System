<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Update Employee Information</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(to right, #e0c3fc, #8ec5fc);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 20px;
    }

    .form-container {
      background: rgba(255, 255, 255, 0.95);
      padding: 40px;
      border-radius: 20px;
      box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
      width: 100%;
      max-width: 650px;
      animation: slideFade 0.6s ease-in-out;
    }

    @keyframes slideFade {
      from { opacity: 0; transform: translateY(30px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .form-title {
      text-align: center;
      color: #333;
      font-size: 28px;
      font-weight: 600;
      margin-bottom: 10px;
    }

    p {
      text-align: center;
      font-size: 14px;
      color: #666;
      margin-bottom: 25px;
    }

    .form-group {
      margin-bottom: 20px;
    }

    .form-row {
      display: flex;
      gap: 20px;
    }

    .form-row .form-group {
      flex: 1;
    }

    label {
      display: block;
      margin-bottom: 8px;
      color: #444;
      font-weight: 500;
      font-size: 15px;
    }

    input, select, textarea {
      width: 100%;
      padding: 12px 15px;
      border: 2px solid #e0e0e0;
      border-radius: 10px;
      font-size: 16px;
      background-color: #f9f9f9;
      transition: 0.3s ease;
    }

    input:focus, select:focus, textarea:focus {
      outline: none;
      border-color: #7b2ff7;
      background-color: #fff;
      box-shadow: 0 0 0 4px rgba(123, 47, 247, 0.1);
      transform: scale(1.01);
    }

    .radio-group {
      display: flex;
      gap: 20px;
      margin-top: 10px;
    }

    .radio-item {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    input[type="radio"] {
      width: 18px;
      height: 18px;
      cursor: pointer;
    }

    .submit-btn {
      width: 100%;
      background: linear-gradient(to right, #7b2ff7, #f107a3);
      color: white;
      padding: 16px;
      border: none;
      border-radius: 12px;
      font-size: 18px;
      font-weight: 600;
      cursor: pointer;
      transition: 0.3s ease;
      margin-top: 15px;
    }

    .submit-btn:hover {
      box-shadow: 0 10px 25px rgba(123, 47, 247, 0.3);
      transform: translateY(-2px);
    }

    @media (max-width: 600px) {
      .form-row {
        flex-direction: column;
      }

      .form-container {
        padding: 30px 20px;
      }

      .form-title {
        font-size: 24px;
      }
    }
  </style>
</head>
<body>

  <div class="form-container">
    <h1 class="form-title">Update Employee Information</h1>
    <p>To update the employee, use the registered ID below 👨‍💼</p>

    <form action="updateEmployee" method="post">
      <div class="form-row">
        <div class="form-group">
          <label for="id">Employee ID *</label>
          <input type="text" id="id" name="id" required>
        </div>
        <div class="form-group">
          <label for="name">Full Name *</label>
          <input type="text" id="name" name="name" required>
        </div>
      </div>

      <div class="form-row">
        <div class="form-group">
          <label for="email">Email Address *</label>
          <input type="email" id="email" name="email" required>
        </div>
        <div class="form-group">
          <label for="contact">Contact Number *</label>
          <input type="tel" id="contact" name="contact" required>
        </div>
      </div>

      <div class="form-row">
        <div class="form-group">
          <label for="age">Age *</label>
          <input type="number" id="age" name="age" min="18" max="65" required>
        </div>
        <div class="form-group">
          <label for="salary">Salary *</label>
          <input type="number" id="salary" name="salary" min="0" step="0.01" required>
        </div>
      </div>

      <div class="form-group">
        <label for="dept">Department *</label>
        <select id="dept" name="dept" required>
          <option value="">Select Department</option>
          <option value="HR">Human Resources</option>
          <option value="IT">Information Technology</option>
          <option value="Finance">Finance</option>
          <option value="Marketing">Marketing</option>
          <option value="Operations">Operations</option>
          <option value="Sales">Sales</option>
          <option value="Support">Customer Support</option>
        </select>
      </div>

      <div class="form-group">
        <label>Gender *</label>
        <div class="radio-group">
          <div class="radio-item">
            <input type="radio" id="male" name="gender" value="Male" required>
            <label for="male">Male</label>
          </div>
          <div class="radio-item">
            <input type="radio" id="female" name="gender" value="Female" required>
            <label for="female">Female</label>
          </div>
          <div class="radio-item">
            <input type="radio" id="other" name="gender" value="Other" required>
            <label for="other">Other</label>
          </div>
        </div>
      </div>

      <div class="form-group">
        <label for="address">Address *</label>
        <textarea id="address" name="address" placeholder="Enter complete address..." required></textarea>
      </div>

      <button type="submit" class="submit-btn">Update Employee Information</button>
    </form>
  </div>

</body>
</html>
