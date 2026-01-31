<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Department Management - Admin Panel</title>
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>

    <style>
        body {
            background-color: #eef2f7;
        }

        .container {
            max-width: 520px;
            margin: 40px auto;
            padding: 40px;
            background-color: #ffffff;
            border-radius: 18px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        .btn {
            padding: 12px;
            font-size: 1.05em;
            margin-bottom: 12px;
        }

        .btn i {
            margin-right: 8px;
        }

        .d-grid {
            gap: 14px;
        }

        .back-btn {
            margin-top: 25px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Department Management - Admin Panel</h2>

    <div class="d-grid">
        <a href="AddDep" class="btn btn-outline-primary">
            <i class="fa-solid fa-building-circle-arrow-right"></i> Add Department
        </a>
        <a href="UpdateDep" class="btn btn-outline-warning">
            <i class="fa-solid fa-pen-to-square"></i> Update Department
        </a>
        <a href="Deletedept" class="btn btn-outline-danger">
            <i class="fa-solid fa-trash"></i> Delete Department
        </a>
        <a href="ListAllDep" class="btn btn-outline-secondary">
            <i class="fa-solid fa-list"></i> List Departments
        </a>
        <a href="home" class="btn btn-outline-dark back-btn">
            <i class="fa-solid fa-arrow-left"></i> Back to Home
        </a>
    </div>
</div>

</body>
</html>
