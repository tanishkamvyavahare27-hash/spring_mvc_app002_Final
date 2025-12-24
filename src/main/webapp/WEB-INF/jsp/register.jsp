<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Account - TMV Bank</title>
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
        max-width: 380px;   /* Smaller width */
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

    .btn-create {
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

    .btn-create:hover {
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
    <h2>Create Account</h2>
    <p>Fill in details to register</p>
    <form action="create_Account" method="post">
        <input type="text" name="id" class="form-control" placeholder="ID" required>
        <input type="text" name="name" class="form-control" placeholder="Full Name" required>
        <input type="number" name="bal" class="form-control" placeholder="Balance" required>
        <input type="text" name="address" class="form-control" placeholder="Address" required>
        <input type="number" name="date_Of_Creation" class="form-control" placeholder="Date Of Creation" required>
        <input type="text" name="accType" class="form-control" placeholder="Account Type" required>
        <input type="number" name="min_balance" class="form-control" placeholder="Min Balance" required>
        <input type="text" name="status" class="form-control" placeholder="Status" required>
        <button type="submit" class="btn btn-create">Create Account</button>
    </form>
    <div class="extra-text">
        Already have an account? <a href="login-page">Login</a>
    </div>
</div>

</body>
</html>
