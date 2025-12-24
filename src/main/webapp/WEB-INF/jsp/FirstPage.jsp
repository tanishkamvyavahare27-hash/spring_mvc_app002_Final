<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>TMV Bank Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<style>
    body {
        margin: 0;
        padding: 0;
        min-height: 100vh;
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #e6ccff, #d8bfd8, #f9c5d1);
        display: flex;
        justify-content: center;
        align-items: flex-start;
    }

    /* Running bank name */
    .marquee-container {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        background: #4b0082;
        color: white;
        padding: 8px 0;
        font-size: 1.2rem;
        font-weight: bold;
        overflow: hidden;
        z-index: 1000;
        text-shadow: 0 0 10px rgba(255,255,255,0.8);
    }
    .marquee-text {
        display: inline-block;
        white-space: nowrap;
        padding-left: 100%;
        animation: marquee 12s linear infinite;
    }
    @keyframes marquee {
        0%   { transform: translateX(0%); }
        100% { transform: translateX(-100%); }
    }

    /* Dashboard container */
    .dashboard {
        background: rgba(255,255,255,0.95);
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        width: 100%;
        max-width: 950px;
        margin-top: 80px; /* pushes below marquee */
    }

    .dashboard h2 {
        color: #4b0082;
        margin-bottom: 30px;
        font-weight: bold;
        text-align: center;
        text-shadow: 0 0 5px rgba(75,0,130,0.3);
    }

    /* Cards */
    .card-custom {
        background: #f7f0ff;
        border: none;
        border-radius: 18px;
        transition: all 0.3s ease;
        text-align: center;
        padding: 25px 15px;
        height: 150px;
        display: flex;
        flex-direction: column;
        justify-content: center;
    }

    .card-custom:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 25px rgba(123, 47, 247, 0.2);
        background: #efe0ff;
    }

    .card-custom i {
        font-size: 2.2rem;
        margin-bottom: 12px;
        color: #7a5dc7;
        text-shadow: 0 0 6px rgba(122,93,199,0.5);
    }

    .card-custom a {
        text-decoration: none;
        font-weight: 600;
        color: #4b0082;
        display: block;
    }

    .card-custom a:hover {
        color: #7a5dc7;
    }
</style>
</head>
<body>

<!-- Running Bank Name -->
<div class="marquee-container">
    <div class="marquee-text"> Welcome to TMV Bank of India -:Safe | Secure | Reliable Digital Banking </div>
</div>

<div class="dashboard">
    <h2>Welcome to TMV Bank of India</h2>
    <div class="row g-4">
        
        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-person-plus"></i>
                <a href="register-form">Create Account</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-person-dash"></i>
                <a href="delete-form">Delete Account</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-search"></i>
                <a href="select-form">Get Single Record</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-list-check"></i>
                <a href="selectAll">Get All Records</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-ui-checks"></i>
                <a href="selectType-form">Records by Type</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-geo-alt"></i>
                <a href="selectArea-form">Records by Area</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-eye-slash"></i>
                <a href="inactive">Inactive Records</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-cash-stack"></i>
                <a href="minus">Update Salary</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-arrow-left-right"></i>
                <a href="transfer-form">Transaction</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-bank"></i>
                <a href="loanForm">Take Loan</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-custom">
                <i class="bi bi-info-circle"></i>
                <a href="IdLoan">Loan Information</a>
            </div>
        </div>

    </div>
</div>

</body>
</html>
