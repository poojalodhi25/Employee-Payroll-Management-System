<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.emp.pojo.Employee" %>
<html>
<head>
    <title>Search Employee</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f9;
            padding: 40px;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
        }

        form {
            max-width: 400px;
            margin: 0 auto;
            padding: 25px;
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        label, input[type="text"] {
            display: block;
            width: 100%;
            margin-bottom: 15px;
            font-size: 16px;
        }

        input[type="text"] {
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        input[type="submit"] {
            width: 100%;
            padding: 10px;
            background: #3498db;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background: #2980b9;
        }

        .details, .message {
            max-width: 600px;
            margin: 30px auto;
            background: #ffffff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .details p {
            font-size: 16px;
            margin: 8px 0;
            color: #333;
        }

        .message {
            color: red;
            text-align: center;
            font-size: 18px;
        }
    </style>
</head>
<body>

    <h2>Search Employee by ID</h2>

    <form action="search" method="post">
        <label for="id">Employee ID:</label>
        <input type="text" name="id" id="id" required />
        <input type="submit" value="Search" />
    </form>

    <%
        Employee emp = (Employee) request.getAttribute("employee");
        String message = (String) request.getAttribute("message");

        if (emp != null) {
    %>
        <div class="details">
            <h3>Employee Details</h3>
            <p><strong>ID:</strong> <%= emp.getId() %></p>
            <p><strong>Name:</strong> <%= emp.getName() %></p>
            <p><strong>Email:</strong> <%= emp.getEmail() %></p>
            <p><strong>Contact:</strong> <%= emp.getContact() %></p>
            <p><strong>Age:</strong> <%= emp.getAge() %></p>
            <p><strong>Salary:</strong> ₹<%= emp.getSalary() %></p>
            <p><strong>Department:</strong> <%= emp.getDepts() %></p>
            <p><strong>Gender:</strong> <%= emp.getGender() %></p>
            <p><strong>Address:</strong> <%= emp.getAddress() %></p>
        </div>
    <%
        } else if (message != null) {
    %>
        <div class="message"><%= message %></div>
    <%
        }
    %>

</body>
</html>
