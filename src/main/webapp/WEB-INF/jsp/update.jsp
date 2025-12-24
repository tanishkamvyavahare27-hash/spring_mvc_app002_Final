<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Account - TMV Bank</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        margin: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(135deg, #e6e6fa, #d8bfd8, #f9c5d1);
    }

    .form-container {
        background: rgba(255, 255, 255, 0.9);
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        width: 100%;
        max-width: 380px;
        text-align: center;
    }

    .form-container h2 {
        font-size: 1.5rem;
        font-weight: bold;
        margin-bottom: 15px;
        color: #4b0082;
    }

    .form-container p {
        font-size: 0.85rem;
        color: #666;
        margin-bottom: 20px;
    }

    .form-control {
        background: #f8f5ff;
        border: 1px solid #d8bfd8;
        border-radius: 10px;
        padding: 10px;
        margin-bottom: 12px;
        font-size: 0.9rem;
    }

    .form-control:focus {
        border-color: #8a2be2;
        box-shadow: 0 0 6px #d8bfd8;
    }

    .btn-update {
        background: linear-gradient(to right, #9370db, #ba55d3);
        border: none;
        border-radius: 25px;
        padding: 10px;
        font-weight: bold;
        font-size: 0.95rem;
        color: white;
        transition: all 0.3s ease;
        width: 100%;
    }

    .btn-update:hover {
        transform: scale(1.05);
        box-shadow: 0 4px 15px rgba(138, 43, 226, 0.4);
    }

    .extra-text {
        margin-top: 10px;
        font-size: 0.85rem;
        color: #4b0082;
    }

    .extra-text a {
        color: #8a2be2;
        font-weight: 600;
        text-decoration: none;
    }

    .extra-text a:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

<div class="form-container">
    <h2>Update Account</h2>
    <p>Modify your account details below</p>
    <form action="updateAccount" method="post">
        <input type="hidden" name="id" value="${acc.id}">
        <input type="text" name="name" class="form-control" placeholder="Full Name" value="${acc.name}" required>
        <input type="number" name="bal" class="form-control" placeholder="Balance" value="${acc.bal}" required>
        <input type="text" name="address" class="form-control" placeholder="Address" value="${acc.address}" required>
        <input type="number" name="date_of_creation" class="form-control" placeholder="Date Of Creation" value="${acc.date_of_creation}" required>
        <input type="text" name="accType" class="form-control" placeholder="Account Type" value="${acc.accType}" required>
        <input type="number" name="min_balance" class="form-control" placeholder="Min Balance" value="${acc.min_balance}" required>
        <input type="text" name="status" class="form-control" placeholder="Status" value="${acc.status}" required>
        <button type="submit" class="btn btn-update">Update Account</button>
    </form>
 
</div>

</body>
</html>
