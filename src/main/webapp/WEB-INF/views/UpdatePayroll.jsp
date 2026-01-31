<%@page import="com.emp.pojo.Payroll"%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.emp.pojo.Employee" %>
<%@ page import="com.emp.pojo.Department" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8" />
    <title>Update Payroll</title> <!-- ✅ CHANGED: Title corrected to 'Update Payroll' -->
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 520px;
            margin: 40px auto;
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }
        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #444;
        }
        input, select {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 15px;
        }
        button {
            width: 100%;
            padding: 12px;
            background-color: #007bff;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0069d9;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Update Payroll</h2>

    <form action="updatePayroll" method="post">

        <label>Employee</label>
        <%
            Payroll emp = (Payroll) request.getAttribute("pay");
            String msg = (String) request.getAttribute("msg");

            if (msg != null) {
        %>
            <p style="color: green;"><%= emp.getEmployee().getName() %></p>
        <%
            }

            if (emp != null) {
        %>
            <p>
                <strong>Name:</strong>
                <%= emp.getEmployee().getName() %>
            </p>
            <p>
                <strong>Department:</strong>
                <%
                    if (emp.getEmployee().getDepts() != null) {
                        out.print(emp.getEmployee().getDepts());
                    } else {
                        out.print("No department found");
                    }
                %>
            </p>

            <!-- ✅ CHANGED: Always include hidden fields here, outside the inner if -->
            <input type="hidden" name="employeeId" value="<%= emp.getEmployee().getId() %>">
            <input type="hidden" name="departmentId" value="<%= emp.getDepartment().getId() %>">
            <input type="hidden" name="id" value="<%= emp.getId() %>">
            <!-- ✅ CHANGED END -->

            <%
                if (msg != null) {
                    out.print(msg);
                }
            %>

        <%
            }
        %>

        <label>Basic Salary (INR)</label>
        <input type="number" name="basicSal" min="0" required />

        <label>Performance Rating (1.0 to 10.0)</label>
        <input type="number" name="performanceRating" step="0.1" min="1.0" max="10.0" required />

        <label>Pay Date</label>
        <input type="date" name="pay_date" required />

        <button type="submit">Save Payroll</button>
    </form>

    <% 
        // ✅ Removed duplicate msg display block — not needed 
    %>
</div>

</body>
</html>
