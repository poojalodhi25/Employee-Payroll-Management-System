<%@ page import="java.util.List"%>
<%@ page import="com.emp.pojo.Employee"%>
<%@ page import="com.emp.pojo.Department"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Payroll</title>
<style>
body {
	font-family: 'Segoe UI', sans-serif;
	background: #f4f6f9;
	margin: 0;
	padding: 0;
}

.container {
	width: 500px;
	margin: 40px auto;
	background: #fff;
	padding: 30px;
	border-radius: 12px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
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
	background-color: #0056b3;
}
</style>
</head>
<body>

	<div class="container">
		<h2>Add Payroll Entry</h2>

		<form action="savePayroll" method="post">

		
			<%
			Employee emp = (Employee) request.getAttribute("ps");
			String msg = (String) request.getAttribute("msg");
			
			
			if (msg != null) {
			%>
			<p style="color: green;"><%=msg%></p>
			<%
			}

			if (emp != null) {
			%>
			<p>
				<strong>Name:</strong>
				<%=emp.getName()%></p>
			<p>
				<strong>Department:</strong>
				<%
				if (emp != null && emp.getDepts() != null) {
					out.print(emp.getDepts()); 
					
					
					%>
					<input type="hidden" name="employeeId" value="<%=emp.getId()%>">
			        <input type="hidden" name="departmentId" value="<%=emp.getId()%>">
			        <% 
				} else {
					out.print("No department found");
				}
				%>
				
			</p>

			</p>
			<%
			} else {
			%>
			<p>
				<strong>Error:</strong> No employee data found.
			</p>
			<%
			}
			%>


			<!-- Basic Salary -->
			<label>Basic Salary (INR)</label> <input type="number"
				name="basicSal" min="0" required>

			<!-- Performance Rating -->
			<label>Performance Rating (1.0 to 10.0)</label> <input type="number"
				name="performanceRating" step="0.1" min="1.0" max="10.0" required>

			<!-- Pay Date -->
			<label>Pay Date</label> <input type="date" name="payDate" required>

			<button type="submit">Generate & Save Payroll</button>
		</form>
	</div>

</body>
</html>