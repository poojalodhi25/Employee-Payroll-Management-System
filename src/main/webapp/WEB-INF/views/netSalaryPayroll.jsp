
<html>
<head>
    <title>Payroll Entry</title>
    <style>
      body {
        font-family: Arial, sans-serif;
        background-color: #f7f9fc;
        margin: 20px;
      }
      h2 {
        color: #333;
        text-align: center;
      }
      form {
        background: white;
        padding: 20px;
        border-radius: 8px;
        max-width: 450px;
        margin: 0 auto;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
      }
      label {
        display: block;
        margin-top: 12px;
        font-weight: bold;
      }
      input[type="number"], select {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 4px;
        box-sizing: border-box;
      }
      button {
        margin-top: 20px;
        background-color: #4CAF50;
        color: white;
        border: none;
        padding: 12px;
        cursor: pointer;
        border-radius: 4px;
        font-size: 16px;
        width: 100%;
      }
      button:hover {
        background-color: #45a049;
      }
    </style>
</head>
<body>

<h2>Payroll Entry Form</h2>

<form action="savePayroll" method="post">
    <label for="employee">Employee:</label>
    <select id="employee" name="employee.id" required>
        <option value="">-- Select Employee --</option>
        <c:forEach var="emp" items="${employeeList}">
            <option value="${emp.id}">${emp.name}</option>
        </c:forEach>
    </select>

    <label for="department">Department:</label>
    <select id="department" name="department.id" required>
        <option value="">-- Select Department --</option>
        <c:forEach var="dept" items="${departmentList}">
            <option value="${dept.id}">${dept.name}</option>
        </c:forEach>
    </select>

    <label for="basicSal">Basic Salary:</label>
    <input type="number" id="basicSal" name="basicSal" min="0" required />

    <label for="prfmBonus">Performance Bonus:</label>
    <input type="number" id="prfmBonus" name="prfmBonus" min="0" value="0" />

    <label for="hra">HRA:</label>
    <input type="number" id="hra" name="hra" min="0" required />

    <label for="pf">PF:</label>
    <input type="number" id="pf" name="pf" min="0" required />

    <label for="incmTx">Income Tax:</label>
    <input type="number" id="incmTx" name="incmTx" min="0" required />

    <label for="prfsnlTx">Professional Tax:</label>
    <input type="number" id="prfsnlTx" name="prfsnlTx" min="0" required />

    <label for="othrDdctn">Other Deductions:</label>
    <input type="number" id="othrDdctn" name="othrDdctn" min="0" value="0" />

    <label for="netSal">Net Salary:</label>
    <input type="number" id="netSal" name="netSal" min="0" required />

    <button type="submit">Save Payroll</button>
</form>

</body>
</html>
