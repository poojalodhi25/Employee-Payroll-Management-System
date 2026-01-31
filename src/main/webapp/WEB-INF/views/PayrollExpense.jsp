<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payroll Expense Summary</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
body {
    background-color: #f0f4f8;
}
.container {
    max-width: 1000px;
    margin: 30px auto;
    padding: 40px;
    background-color: #fff;
    border-radius: 16px;
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
}
h2 {
    text-align: center;
    color: #2c3e50;
    margin-bottom: 30px;
}
.form-label {
    font-weight: 600;
}
.expense-table th {
    background-color: #007bff;
    color: white;
    text-align: center;
}
.expense-table td {
    text-align: center;
}
.total-expense {
    font-size: 1.3em;
    font-weight: bold;
    text-align: right;
    margin-top: 20px;
    color: #28a745;
}
</style>
</head>
<body>

<div class="container">
    <h2><i class="fa fa-wallet"></i> Payroll Expense Summary</h2>

    <!-- Filter Section -->
    <form action="GetPayrollExpenses" method="get" class="row g-3 mb-4">
        <div class="col-md-4">
            <label for="month" class="form-label">Select Month</label>
            <select class="form-select" name="month" id="month" required>
                <option value="">Choose...</option>
                <option>January</option><option>February</option><option>March</option>
                <option>April</option><option>May</option><option>June</option>
                <option>July</option><option>August</option><option>September</option>
                <option>October</option><option>November</option><option>December</option>
            </select>
        </div>
        <div class="col-md-4">
            <label for="year" class="form-label">Select Year</label>
            <input type="number" class="form-control" name="year" id="year" placeholder="e.g. 2025" required>
        </div>
        <div class="col-md-4 d-flex align-items-end">
            <button type="submit" class="btn btn-primary w-100"><i class="fa fa-search"></i> View Expenses</button>
        </div>
    </form>

    <!-- Expense Table -->
    <div class="table-responsive">
        <table class="table table-bordered expense-table">
            <thead>
                <tr>
                    <th>Employee ID</th>
                    <th>Name</th>
                    <th>Department</th>
                    <th>Basic</th>
                    <th>Allowances</th>
                    <th>Overtime</th>
                    <th>Gross</th>
                    <th>Deductions</th>
                    <th>Net Salary</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="p" items="${payrollList}">
                    <tr>
                        <td>${p.employee.id}</td>
                        <td>${p.employee.name}</td>
                        <td>${p.employee.department.name}</td>
                        <td>₹${p.basicSalary}</td>
                        <td>₹${p.totalAllowances}</td>
                        <td>₹${p.overtimePay}</td>
                        <td>₹${p.grossSalary}</td>
                        <td>₹${p.totalDeductions}</td>
                        <td><strong>₹${p.netSalary}</strong></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <div class="total-expense">
        Total Payroll Expense: ₹<strong>${totalPayrollExpense}</strong>
    </div>

    <div class="text-center mt-4">
        <a href="PayrollDashboard" class="btn btn-outline-primary"><i class="fa fa-arrow-left"></i> Back to Dashboard</a>
    </div>
</div>

<!-- FontAwesome -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
</body>
</html>
