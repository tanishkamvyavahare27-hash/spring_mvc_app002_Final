<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Loan Records - TMV Bank</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body {
      background: linear-gradient(135deg, #e6ccff, #f9c5d1, #d8bfd8);
      font-family: 'Segoe UI', sans-serif;
      padding: 40px;
    }
    .container {
      background: #fff;
      border-radius: 15px;
      padding: 25px;
      box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    }
    h2 {
      text-align: center;
      color: #4b0082;
      font-weight: bold;
      margin-bottom: 20px;
    }
    .table {
      border: 2px solid #b388eb;
    }
    .table thead {
      background: #d8bfd8;
      color: #4b0082;
      text-align: center;
    }
    .table th, .table td {
      text-align: center;
      vertical-align: middle;
      font-weight: 600;
      border: 2px solid #b388eb !important;
      color: #4b0082;
    }
  </style>
</head>
<body>

<div class="container">
  <h2>Loan Records</h2>
  <table class="table table-bordered table-striped">
    <thead>
      <tr>
        <th>ID</th>
        <th>Account ID</th>
        <th>Amount</th>
        <th>Term (Months)</th>
        <th>Interest Rate</th>
        <th>Loan Type</th>
        <th>Start Date</th>
        <th>End Date</th>
        <th>Remaining Balance</th>
        <th>Status</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>${loan.id}</td>
        <td>${loan.accountId}</td>
        <td>${loan.amount}</td>
        <td>${loan.termMonths}</td>
        <td>${loan.interestRate}</td>
        <td>${loan.loanType}</td>
        <td>${loan.startDate}</td>
        <td>${loan.endDate}</td>
        <td>${loan.remainingBalance}</td>
        <td>${loan.status}</td>
      </tr>
    </tbody>
  </table>
</div>

</body>
</html>
