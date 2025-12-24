<!DOCTYPE html>
<html lang="en">
<head>
  <title>Account Details - TMV Bank</title>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  
  <!-- Bootstrap -->
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
  
  <style>
    body {
      background: linear-gradient(135deg, #e6ccff, #f9c5d1, #d8bfd8);
      font-family: 'Segoe UI', sans-serif;
      padding-top: 40px;
    }
    .container {
      background: #fff;
      padding: 25px;
      border-radius: 15px;
      box-shadow: 0 8px 20px rgba(0,0,0,0.15);
    }
    h2 {
      text-align: center;
      color: #4b0082;
      font-weight: bold;
      margin-bottom: 25px;
    }
    .table {
      border-radius: 10px;
      overflow: hidden;
    }
    .table thead {
      background: linear-gradient(to right, #b388eb, #f9c5d1);
      color: white;
      font-size: 16px;
    }
    .table-striped > tbody > tr:nth-of-type(odd) {
      background-color: #f3e8ff;
    }
    .table-striped > tbody > tr:nth-of-type(even) {
      background-color: #fdf2f8;
    }
    .table td, .table th {
      text-align: center;
      vertical-align: middle;
    }
    /* Make account information bold */
    .table td {
      font-weight: bold;
      color: #4b0082; /* deep purple text */
    }
  </style>
</head>
<body>

<div class="container">
  <h2>TMV Bank of India - Account Details</h2>
  <table class="table table-striped table-bordered">
    <thead>
      <tr>
        <th>Account ID</th>
        <th>Accountant Name</th>
        <th>Balance</th>
        <th>Address</th>
        <th>Date Of Creation</th>
        <th>Account Type</th>
        <th>Minimum Balance</th>
        <th>Status</th>
      </tr>
    </thead>
    <tbody>
      <tr>
        <td>${a.id}</td>
        <td>${a.name}</td>
        <td>${a.bal}</td>
        <td>${a.address}</td>
        <td>${a.date_of_creation}</td>
        <td>${a.accType}</td>
        <td>${a.min_balance}</td>
        <td>${a.status}</td>
      </tr>
    </tbody>
  </table>
</div>

</body>
</html>
