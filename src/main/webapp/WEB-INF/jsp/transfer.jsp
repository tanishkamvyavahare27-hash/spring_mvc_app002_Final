<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="ISO-8859-1">
  <title>Money Transfer - TMV Bank</title>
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
      max-width: 420px;
      text-align: center;
    }
    .form-container h3 {
      margin-bottom: 20px;
      color: #4b0082;
      font-weight: bold;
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
    .message {
      margin-top: 15px;
      font-weight: bold;
    }
  </style>
</head>
<body>

<div class="form-container">
  <h3>Money Transfer</h3>
  <form action="transfer" method="post">
    <div class="mb-3">
      <input type="number" name="senderId" class="form-control" placeholder="Sender ID" required>
    </div>
    <div class="mb-3">
      <input type="number" name="receiverId" class="form-control" placeholder="Receiver ID" required>
    </div>
    <div class="mb-3">
      <input type="number" name="amount" class="form-control" placeholder="Amount" required>
    </div>
    <div class="d-grid">
      <button type="submit" class="btn btn-lavender">Transfer</button>
    </div>
  </form>
  <p class="message text-success">${message}</p>
</div>

</body>
</html>
