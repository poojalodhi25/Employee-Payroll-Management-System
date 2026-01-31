<%@page import="com.emp.pojo.Employee"%>
<%@page import="com.emp.pojo.Department"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="com.emp.pojo.Payroll"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html; charset=UTF-8" %>



<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Payroll List</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f9;
            margin: 0; padding: 0;
        }
        .container {
            width: 900px;
            margin: 40px auto;
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 25px;
        }
        th, td {
            padding: 12px 15px;
            border: 1px solid #ddd;
            text-align: left;
            font-size: 14px;
        }
        th {
            background-color: #007bff;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        .actions a {
            text-decoration: none;
            color: white;
            padding: 6px 12px;
            border-radius: 5px;
            margin-right: 6px;
            font-size: 13px;
        }
        .edit-btn {
            background-color: #28a745;
        }
        .edit-btn:hover {
            background-color: #218838;
        }
        .delete-btn {
            background-color: #dc3545;
        }
        .delete-btn:hover {
            background-color: #c82333;
        }
        .top-actions {
            margin-bottom: 20px;
            text-align: right;
        }
        .top-actions a {
            background-color: #007bff;
            color: white;
            padding: 8px 16px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 15px;
        }
        .top-actions a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Payroll Records</h2>

    <div class="top-actions">
        <a href="AddPayroll">Add New Payroll</a>
    </div>

    <table border="1" cellpadding="10" cellspacing="0" width="100%">
        <thead>
            <tr style="background-color:#007bff; color:white;">
                <th>Payroll ID</th>
                <th>Employee Name</th>
                <th>Department Name</th>
                <th>Basic Salary</th>
                <th>Performance Rating</th>
                <th>Pay Date</th>
                <th>Net Salary</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            List<Payroll> payrollList = (List<Payroll>) request.getAttribute("payrollList");
            List<Employee> emp =(List<Employee>) request.getAttribute("emplistt");
        	List<Department> dept =(List<Department>) request.getAttribute("deptList");
            if (payrollList != null && !payrollList.isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                for (Payroll payroll : payrollList) {
        %>
                    <tr>
                        <td><%= payroll.getId() %></td>
                        <td><%= payroll.getEmployee() != null ? payroll.getEmployee().getName() : "N/A" %></td>
                        <td><%= payroll.getDepartment()!= null ?payroll.getDepartment() : "N/A" %></td>
                       
                        
                        <td><%= payroll.getBasicSal() %></td>
                        <td><%= payroll.getPerformanceRating() %></td>
                        <td><%= payroll.getPayDate() != null ? sdf.format(java.sql.Date.valueOf(payroll.getPayDate())) : "N/A" %></td>
                        <td><%= payroll.getNetSal() %></td>
                        <td>
                            <a href="updatePayrollForm?payrollId=<%= payroll.getId() %>">Edit</a> |
                            <a href="deletePayroll?payrollId=<%= payroll.getId() %>" onclick="return confirm('Are you sure you want to delete this payroll?');">Delete</a>
                        </td>
                    </tr>
        <%
                }
            } else {
        %>
            <tr>
                <td colspan="8" style="text-align:center; color:#777;">No payroll records found.</td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>

</body>
</html>