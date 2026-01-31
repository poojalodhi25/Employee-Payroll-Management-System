<%@page import="org.hibernate.internal.build.AllowSysOut"%>
<%@page import="org.apache.jasper.tagplugins.jstl.core.ForEach"%>
<%@ page import="com.emp.pojo.Department" %>
<%@ page import="com.emp.pojo.Employee" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Department List</title>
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
            vertical-align: top;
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

        .employee-list {
            max-height: 150px;
            overflow-y: auto;
        }
    </style>
</head>
<body>

<h1>Department List</h1>

<%
    List<Department> deptList = (List<Department>) session.getAttribute("departments");
%>

<table>
    <thead>
        <tr>
            <th>Department Name</th>
            <th>Employee Count</th>
            <th>Employee Names</th>
        </tr>
    </thead>
    <tbody>
    <%
        if (deptList != null && !deptList.isEmpty()) {
            for (Department dept : deptList) {
                int count = 0;
    %>
        <tr>
            <td><%= dept.getNames() %></td>
            <td>
                <%
                    List<Employee> empList = (List<Employee>) session.getAttribute("emplist");
                    if (empList != null) {
                        for (Employee e : empList) {
                            if (dept.getNames() != null && dept.getNames().equals(e.getDepts())) {
                               
                                count++;
                            }
                        }
                    }
                    out.print(count);
                %>
            </td>
            <td>
                <%
                    empList = (List<Employee>) session.getAttribute("emplist");
                    if (empList != null) {
                        for (Employee e : empList) {
                            if (dept.getNames() != null && dept.getNames().equals(e.getDepts())) {
                                out.println(e.getName()+"<br>");
                            }
                        }
                    }
                %>
            </td>
        </tr>
    <%
            } 
        } else {
    %>
        <tr>
            <td colspan="3" style="text-align: center; color: #666;">No departments found.</td>
        </tr>
    <%
        } // close outer if
    %>
    </tbody>
</table>

<a href="home" class="back-btn">Back to Home</a>

</body>
</html>
