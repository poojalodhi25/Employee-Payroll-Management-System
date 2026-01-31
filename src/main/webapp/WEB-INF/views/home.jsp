<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Employee Management System</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI Emoji', 'Segoe UI', sans-serif;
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

    nav a, .admin-btn {
      color: #2c3e50;
      text-decoration: none;
      font-weight: 500;
      background: transparent;
      border: 1px solid transparent;
      padding: 8px 12px;
      border-radius: 8px;
      transition: all 0.3s ease;
      cursor: pointer;
    }

    nav a:hover, .admin-btn:hover {
      color: #4b00e0;
      background-color: rgba(255, 255, 255, 0.5);
      transform: scale(1.05);
    }

    .hero {
      display: flex;
      justify-content: space-between;
      padding: 60px;
      gap: 60px;
    }

    .hero-text {
      max-width: 50%;
    }

    .hero-text h1 {
      font-size: 3rem;
      margin-bottom: 20px;
    }

    .hero-text p {
      font-size: 1.1rem;
      margin-bottom: 30px;
    }

    .buttons button {
      padding: 12px 20px;
      margin-right: 12px;
      font-size: 1rem;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      transition: transform 0.3s ease;
    }

    .primary {
      background: #5a4fff;
      color: #fff;
      box-shadow: 0 0 8px #a684ff;
    }

    .secondary {
      background: #e0d6f9;
      color: #000;
    }

    .buttons button:hover {
      transform: scale(1.05);
    }

    .about-project {
      background: #ffffff22;
      padding: 20px;
      border-radius: 20px;
      color: #fff;
      width: 40%;
      backdrop-filter: blur(20px);
    }

    .features {
      padding: 60px 20px;
      background-color: transparent;
      text-align: center;
    }

    .features h2 {
      font-size: 2rem;
      margin-bottom: 10px;
      background: linear-gradient(to right, #fff, #ddd);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .feature-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 40px;
      padding: 20px;
      max-width: 1000px;
      margin: auto;
    }

    .card {
      background: #ffffff22;
      padding: 30px;
      border-radius: 20px;
      backdrop-filter: blur(16px);
      min-height: 220px;
      display: flex;
      flex-direction: column;
      justify-content: center;
      transition: transform 0.3s ease-in-out;
    }

    .card:hover {
      transform: translateY(-5px) scale(1.02);
    }

    .team {
      padding: 60px;
      text-align: center;
    }

    .team-grid {
      display: flex;
      flex-wrap: wrap;
      justify-content: space-evenly;
      gap: 30px;
      padding-top: 60px;
      max-width: 1200px;
      margin: auto;
    }

    .member {
      background: #ffffff22;
      padding: 20px;
      border-radius: 20px;
      text-align: center;
      transition: transform 0.3s ease;
    }

    .member:hover {
      transform: scale(1.05);
    }

    .member img {
      border-radius: 50%;
      width: 120px;
      height: 120px;
      object-fit: cover;
      margin-bottom: 10px;
    }

    .why, .engagement {
      padding: 60px;
      background: #ffffff22;
      margin: 40px 60px;
      border-radius: 20px;
      text-align: center;
      backdrop-filter: blur(18px);
    }

    footer {
      text-align: center;
      padding: 30px;
      background: #00000022;
      font-size: 0.9rem;
      margin-top: 60px;
    }

    .fas, .fa {
      color: #00000080 !important;
    }

    @media (max-width: 768px) {
      .hero {
        flex-direction: column;
        padding: 30px;
      }

      .hero-text, .about-project {
        max-width: 100%;
      }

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
      <a href="home">Home</a>
      <a href="features">Features</a>
      <a href="index">Login</a>
      <a class="admin-btn" href="adminn">ADMIN</a>
    </nav>
  </header>

  <section class="hero">
    <div class="hero-text">
      <h1>Welcome to Employee <br> Management System</h1>
      <p>
        Efficiently manage employee records, attendance, payroll, leave, and more — all from a single dashboard built for performance and ease.
      </p>
      <div class="buttons">
        <button class="primary">Get Started</button>
        <button class="secondary">Learn More</button>
      </div>
    </div>
    <div class="about-project">
      <h2>About the Project</h2>
      <br>
      <p>
        The <b>Employee Management System</b> (EMS) is a powerful, all-in-one HR solution designed to simplify and streamline every aspect of employee administration. From managing profiles, attendance, and leave to automating payroll, performance reviews, and analytics — <b>EMS delivers efficiency, accuracy, and transparency</b> in one smart dashboard. Built with modern technologies and an intuitive user interface, <b>EMS empowers HR teams to focus on people, not paperwork.</b>
      </p>
    </div>
  </section>

  <section class="features" id="features">
    <h2><i class="fas fa-cogs"></i> System Features</h2>
    <div class="feature-grid">
      <div class="card"><h3><i class="fas fa-user"></i> Employee Profiles</h3><p>Manage employee data easily.</p></div>
      <div class="card"><h3><i class="fas fa-clock"></i> Attendance Tracking</h3><p>Monitor attendance and punctuality.</p></div>
      <div class="card"><h3><i class="fas fa-calendar-alt"></i> Leave Management</h3><p>Request and manage leave efficiently.</p></div>
      <div class="card"><h3><i class="fas fa-money-check-alt"></i> Payroll Automation</h3><p>Auto-generate payslips and reports.</p></div>
      <div class="card"><h3><i class="fas fa-chart-line"></i> Performance Reviews</h3><p>Track goals and appraisals.</p></div>
      <div class="card"><h3><i class="fas fa-chart-pie"></i> Analytics & Reports</h3><p>Get real-time HR insights.</p></div>
    </div>
  </section>

  <section class="engagement">
    <h2><i class="fas fa-brain"></i> Employee Engagement</h2>
    <p>
      Track employee satisfaction, feedback, and participation in company activities. Maintain a healthy and productive work culture with surveys, wellness programs, and real-time mood dashboards.
    </p>
  </section>

  <section class="team" id="team">
   
    <h2>
  <i class="fas fa-users" style="color:#ffffff;"></i> 
  Meet Our <span style="color:#ffd700;">Team </span>
</h2>
    <div class="team-grid">
      <div class="member">
        <img src="images/member1.jpg" alt="Kuldeep" />
        <p><strong>Kuldeep Singh Rajput</strong><br><em>Java Developer</em></p>
        <a href="http://linkedin.com/in/kuldeep-singh-rajput-817a512b6" target="_blank">LinkedIn Profile</a>
      </div>
      <div class="member">
        <img src="images/member2.jpg" alt="Yashpal" />
        <p><strong>Yashpal Chandrawanshi</strong><br><em>Java Developer</em></p>
        <a href="http://linkedin.com/in/yashpal-chandrawanshi-5a8117338" target="_blank">LinkedIn Profile</a>
      </div>
      <div class="member">
        <img src="images/member3.jpg" alt="Aakanksha" />
        <p><strong>Aakanksha Solanki</strong><br><em>Java Developer</em></p>
        <a href="http://www.linkedin.com/in/aakanksha-solanki-82b0a7251" target="_blank">LinkedIn Profile</a>
      </div>
      <div class="member">
        <img src="images/member4.jpg" alt="Amber" />
        <p><strong>Amber Mishra</strong><br><em>Java Developer</em></p>
        <a href="http://linkedin.com/in/amber-mishra-776125303" target="_blank">LinkedIn Profile</a>
      </div>
    </div>
  </section>

  <section class="why">
    <h2>Why Choose EMS?</h2>
    <p>
      EMS is a flexible and scalable solution built for real-world HR needs. With a beautiful UI, secure backend, and automation features, it saves time, ensures compliance, and empowers teams.
    </p>
  </section>

  <footer id="contact">
    <p>@2025 Employee Management System. All rights reserved.</p>
    <h2>
    <p>Contact: us on linkedIn </p>
  </footer>
</body>
</html>
