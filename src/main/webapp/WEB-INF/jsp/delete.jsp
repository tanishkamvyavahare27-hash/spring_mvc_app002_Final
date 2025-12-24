<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Delete Account - TMV Bank</title>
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
        max-width: 400px;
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

    .btn-delete {
        background-color: #d8bfd8;
        color: #4b0082;
        font-weight: bold;
        border-radius: 10px;
        transition: all 0.3s ease;
    }

    .btn-delete:hover {
        background-color: #c71585;
        color: white;
        transform: scale(1.05);
    }
</style>
</head>
<body>

<div class="form-container">
    <h3>Delete Account</h3>
    <form action="deleteAccount" method="post">
        <div class="mb-3">
            <input type="text" name="id" class="form-control" placeholder="Enter Account ID">
        </div>
        <div class="d-grid">
            <button type="submit" class="btn btn-delete">Delete Data</button>
        </div>
    </form>
</div>

</body>
</html>
