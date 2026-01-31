<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>EMS - Features</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet" />
  <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(135deg, #5947ff, #d084ff);
      color: #fff;
      scroll-behavior: smooth;
      overflow-x: hidden;
    }

    header {
      position: sticky;
      top: 0;
      z-index: 999;
      width: 100%;
      padding: 20px 60px;
      background: rgba(255, 255, 255, 0.75);
      backdrop-filter: blur(10px);
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .logo {
      font-size: 1.8rem;
      font-weight: 700;
      color: #2c3e50;
    }

    nav {
      display: flex;
      gap: 25px;
      align-items: center;
    }

    nav a {
      color: #2c3e50;
      text-decoration: none;
      font-weight: 500;
      padding: 8px 12px;
      border-radius: 8px;
      transition: all 0.3s ease;
    }

    nav a:hover {
      color: #4b00e0;
      background-color: rgba(255, 255, 255, 0.5);
      transform: scale(1.05);
    }

    .features-section {
      padding: 60px 40px;
      text-align: center;
    }

    .features-section h2 {
      font-size: 2.8rem;
      margin-bottom: 15px;
      font-weight: 700;
    }

    .features-section p {
      font-size: 1.1rem;
      color: #eee;
      margin-bottom: 50px;
      max-width: 800px;
      margin-inline: auto;
    }

    .features-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 30px;
      max-width: 1200px;
      margin: auto;
    }

    .feature-card {
      background: #ffffff22;
      padding: 40px 25px;
      border-radius: 20px;
      backdrop-filter: blur(16px);
      text-align: center;
      transition: transform 0.3s ease;
      color: #fff;
    }

    .feature-card:hover {
      transform: translateY(-10px) scale(1.03);
    }

    .feature-icon {
      font-size: 40px;
      margin-bottom: 20px;
      color: black !important;
    }

    .feature-title {
      font-size: 1.4rem;
      font-weight: 600;
      margin-bottom: 10px;
    }

    .feature-desc {
      font-size: 1rem;
      color: #ddd;
    }

    footer {
      text-align: center;
      padding: 30px;
      background: #00000022;
      font-size: 0.9rem;
      margin-top: 60px;
    }

    @media (max-width: 768px) {
      header {
        flex-direction: column;
      }

      nav {
        margin-top: 10px;
        flex-direction: column;
        gap: 12px;
      }
    }
  </style>
</head>
<body>

  <header>
    <div class="logo">Employee Management</div>
    <nav>
      <a href="index.jsp">Home</a>
      <a href="features.jsp">Features</a>
      <a href="login.jsp">Login</a>
      <a href="register.jsp">Register</a>
    </nav>
  </header>

  <section class="features-section">
    <h2>🚀 Key Features</h2>
    <p>Experience the future of HR with intelligent tools that simplify management and boost efficiency.</p>

    <div class="features-grid">
      <div class="feature-card">
        <div class="feature-icon"><i class="fas fa-users"></i></div>
        <div class="feature-title">Employee Profiles</div>
        <div class="feature-desc">Maintain detailed records including personal, professional, and contact information.</div>
      </div>

      <div class="feature-card">
        <div class="feature-icon"><i class="fas fa-calendar-check"></i></div>
        <div class="feature-title">Attendance Tracking</div>
        <div class="feature-desc">Track daily presence, punctuality, and leave status in real-time.</div>
      </div>

      <div class="feature-card">
        <div class="feature-icon"><i class="fas fa-dollar-sign"></i></div>
        <div class="feature-title">Payroll Automation</div>
        <div class="feature-desc">Automate salary, bonuses, tax deductions, and generate payslips easily.</div>
      </div>

      <div class="feature-card">
        <div class="feature-icon"><i class="fas fa-chart-line"></i></div>
        <div class="feature-title">Performance Reviews</div>
        <div class="feature-desc">Conduct evaluations and track growth using review metrics and goal analysis.</div>
      </div>

      <div class="feature-card">
        <div class="feature-icon"><i class="fas fa-file-alt"></i></div>
        <div class="feature-title">Reports & Analytics</div>
        <div class="feature-desc">Visual dashboards and smart reports to help with HR planning and decisions.</div>
      </div>

      <div class="feature-card">
        <div class="feature-icon"><i class="fas fa-cogs"></i></div>
        <div class="feature-title">Admin Control</div>
        <div class="feature-desc">Manage departments, roles, permissions, and system settings with ease.</div>
      </div>
    </div>
  </section>

  <footer>
    &copy; 2025 Employee Management System. All rights reserved.
  </footer>

</body>
</html>
