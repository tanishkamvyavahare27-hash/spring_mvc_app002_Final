<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Loan Details - TMV Bank</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(135deg, #e6ccff, #f9c5d1, #d8bfd8); /* lavender gradient */
      font-family: 'Segoe UI', sans-serif;
      min-height: 100vh; /* full height */
      display: flex;
      justify-content: center;  /* horizontal center */
      align-items: center;      /* vertical center */
    }
    .form-box {
      background: #fff;
      border: 2px solid #b388eb; /* lavender border */
      border-radius: 0;          /* square corners */
      width: 100%;
      max-width: 500px;
      padding: 20px;
    }
    h2, h3 {
      text-align: center;
      color: #4b0082;
      font-weight: bold;
      font-size: 1.3rem;
      margin-bottom: 15px;
    }
    .table {
      border: 2px solid #b388eb;
      font-size: 0.9rem;
      margin-bottom: 0;
    }
    .table th, .table td {
      border: 2px solid #b388eb !important;
      padding: 6px 10px;
      text-align: center;
      vertical-align: middle;
      font-weight: 600;
      color: #4b0082;
    }
    .table th {
      background: #d8bfd8;
      color: #4b0082;
    }
    .btn-lavender {
      background: #d8bfd8;
      color: #4b0082;
      font-weight: bold;
      border: 2px solid #9370DB;
      border-radius: 0; /* square button */
      padding: 6px 12px;
    }
    .btn-lavender:hover {
      background: #9370DB;
      color: #fff;
    }
    .form-control {
      border-radius: 0; /* square inputs */
      border: 2px solid #b388eb;
      font-size: 0.9rem;
      padding: 6px 8px;
    }
  </style>
</head>
<body>

<div class="form-box">
  <h2>Find Loan by ID</h2>
  
  <form action="loanById" method="get" class="mb-3 d-flex">
    <input type="text" name="id" class="form-control me-2" placeholder="Enter Loan ID" required>
    <button type="submit" class="btn btn-lavender">Search</button>
  </form>

  <c:if test="${not empty loan}">
    <h3>Loan Details</h3>
    <table class="table table-bordered">
      <tbody>
        <tr><th>ID</th><td>${loan.id}</td></tr>
        <tr><th>Account ID</th><td>${loan.account_id}</td></tr>
        <tr><th>Amount</th><td>${loan.amount}</td></tr>
        <tr><th>Term Months</th><td>${loan.term_months}</td></tr>
        <tr><th>Interest Rate</th><td>${loan.interest_rate}</td></tr>
        <tr><th>Loan Type</th><td>${loan.loan_type}</td></tr>
        <tr><th>Start Date</th><td>${loan.start_date}</td></tr>
        <tr><th>End Date</th><td>${loan.end_date}</td></tr>
        <tr><th>Remaining Balance</th><td>${loan.remaining_balance}</td></tr>
        <tr><th>Status</th><td>${loan.status}</td></tr>
      </tbody>
    </table>
  </c:if>
</div>

</body>
</html>
