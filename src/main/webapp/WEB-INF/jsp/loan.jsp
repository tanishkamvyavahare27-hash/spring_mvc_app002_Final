<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <title>Loan Form - TMV Bank</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: linear-gradient(135deg, #e6ccff, #f9c5d1, #d8bfd8);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      font-family: 'Segoe UI', sans-serif;
    }
    .form-container {
      background: white;
      padding: 35px;
      border-radius: 15px;
      box-shadow: 0 8px 25px rgba(0,0,0,0.15);
      width: 100%;
      max-width: 500px;
    }
    .form-container h3 {
      margin-bottom: 20px;
      color: #4b0082;
      font-weight: bold;
      text-align: center;
    }
    .form-control {
      border-radius: 10px;
      border: 1px solid #c49ac4;
    }
    .form-control:focus {
      box-shadow: 0 0 8px #c49ac4;
      border-color: #8a2be2;
    }
    .btn-lavender {
      background-color: #d8bfd8;
      color: #4b0082;
      font-weight: bold;
      border-radius: 10px;
      transition: all 0.3s ease;
    }
    .btn-lavender:hover {
      background-color: #8a2be2;
      color: white;
      transform: scale(1.05);
    }
  </style>
</head>
<body>

<div class="form-container">
  <h3>Loan Application Form</h3>
  <form action="createLoan" method="post">
    
    <div class="mb-3">
      <input type="text" name="accountId" class="form-control" placeholder="Account ID" required>
    </div>

    <div class="mb-3">
      <input type="number" name="amount" class="form-control" placeholder="Amount" required>
    </div>

    <div class="mb-3">
      <input type="number" name="termMonths" class="form-control" placeholder="Term (Months)" required>
    </div>

    <div class="mb-3">
      <input type="number" step="0.01" name="interestRate" class="form-control" placeholder="Interest Rate (%)" required>
    </div>

    <div class="mb-3">
      <input type="text" name="loanType" class="form-control" placeholder="Loan Type (e.g., Home, Car, Personal)" required>
    </div>

    <div class="mb-3">
      <input type="date" name="startDate" class="form-control" placeholder="Start Date" required>
    </div>

    <div class="mb-3">
      <input type="date" name="endDate" class="form-control" placeholder="End Date" required>
    </div>

    <div class="mb-3">
      <input type="number" name="remainingBalance" class="form-control" placeholder="Remaining Balance" required>
    </div>

    <div class="mb-3">
      <input type="text" name="status" class="form-control" placeholder="Status (Active/Closed)" required>
    </div>

    <div class="d-grid">
      <button type="submit" class="btn btn-lavender">Submit Loan</button>
    </div>
  </form>
</div>

</body>
</html>
