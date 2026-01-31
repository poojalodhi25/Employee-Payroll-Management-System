<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payroll Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #eef2f7;
        }

        .container {
            max-width: 520px;
            height:630px;
            margin: 10px auto;
            padding: 50px;
            background-color: white;
            border-radius: 18px;
            box-shadow: 0 8px 20px ;
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        .btn {
            padding: 10px;
            font-size: 1.1em;
            margin-bottom: 12px;
           
        }

        .btn i {
            margin-right: 8px;
        }

    </style>
</head>
<body>

<div class="container">
    <h2>Payroll Management Dashboard</h2>

    <div class="d-grid gap-3">
        <a href="firstpage" class="btn btn-outline-primary">
            <i class="fa fa-plus-circle"></i> Add New Payroll Record
        </a>

        <a href="UpdatePayroll" class="btn btn-outline-warning">
            <i class="fa fa-edit"></i> Update Existing Payroll
        </a>

        <a href="ListPayroll" class="btn btn-outline-secondary">
            <i class="fa fa-table"></i> View All Payroll Records
        </a>

        <a href="netSalaryPayroll" class="btn btn-outline-success">
            <i class="fa fa-calculator"></i> Calculate Net Salary (with Deductions)
        </a>

        <a href="PayrollExpense" class="btn btn-outline-dark">
            <i class="fa fa-money-bill-wave"></i> View Total Payroll Expense
        </a>
        

        <a href="home" class="btn btn-outline-danger">
            <i class="fa fa-arrow-left"></i> Back to Admin Home
        </a>
    </div>
</div>

<!-- Optional FontAwesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

</body>
</html>