<%@page import="com.emp.pojo.Employee"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee List</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9;
            padding: 40px;
        }

        h1 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #3498db;
            color: white;
        }

        tr:hover {
            background-color: #f1f1f1;
        }

        .back-btn {
            display: inline-block;
            margin-top: 30px;
            text-decoration: none;
            padding: 10px 20px;
            background-color: #2c3e50;
            color: white;
            border-radius: 6px;
        }

        .back-btn:hover {
            background-color: #1a252f;
        }
    </style>
</head>
<body>

    <h1>Employee List</h1>
<form action="ListAll" method="post">
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Contact</th>
                <th>Age</th>
                <th>Salary</th>
                <th>Department</th>
                <th>Gender</th>
                <th>Address</th>
            </tr>
        </thead>
        <tbody>
            <%List<Employee> lst=(List)session.getAttribute("empList");
               for(int i=0;i<lst.size();i++){
            	Employee emp=lst.get(i);
            %>
            	<tr>
            	<td><%=emp.getId() %></td>
            	<td><%=emp.getName() %></td>
            	<td><%=emp.getEmail() %></td>
            	<td><%=emp.getContact() %></td>
            	<td><%=emp.getAge() %></td>
            	<td><%=emp.getSalary() %></td>
            	<td><%=emp.getDepts() %></td>
            	<td><%=emp.getGender() %></td>
            	<td><%=emp.getAddress() %></td>
            	</tr>
            <%
            }
            %>
        </tbody>
    </table>
    </form>

    <a href="home" class="back-btn">Back to Home</a>

</body>
</html>
