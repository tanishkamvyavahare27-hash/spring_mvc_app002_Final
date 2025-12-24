<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TMV Bank - Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    margin: 0;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
    color: #fff;
    overflow: hidden;
}

/* Container */
.login-container {
    display: flex;
    align-items: center;
    justify-content: space-between;
    width: 90%;
    max-width: 900px;
    background: rgba(255, 255, 255, 0.08);
    border-radius: 20px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.7);
    backdrop-filter: blur(12px);
    padding: 40px;
}

/* Left Form */
.login-box {
    flex: 1;
    padding: 30px;
    text-align: center;
}

.login-box img {
    width: 70px;
    margin-bottom: 15px;
}

.login-box h2 {
    font-weight: bold;
    margin-bottom: 25px;
    color: #d8bfd8;
}

.form-control {
    margin-bottom: 15px;
    border-radius: 10px;
    padding: 12px;
    border: 1px solid #9370db;
    background: rgba(255,255,255,0.1);
    color: #fff;
}

.form-control::placeholder {
    color: #ccc;
}

.form-control:focus {
    box-shadow: 0 0 10px #9370db;
    border-color: #b388eb;
    background: rgba(255,255,255,0.2);
}

/* Button */
.btn-login {
    background: linear-gradient(to right, #9370db, #6a5acd);
    color: #fff;
    font-weight: 600;
    border: none;
    width: 100%;
    padding: 12px;
    border-radius: 25px;
    transition: 0.3s;
}
.btn-login:hover {
    background: #b388eb;
    transform: scale(1.05);
}

/* Extra links */
.login-box a {
    display: block;
    margin-top: 10px;
    font-size: 0.9rem;
    color: #b19cd9;
    text-decoration: none;
}
.login-box a:hover {
    text-decoration: underline;
}

/* Right Side - Bank Graphic */
.bank-graphic {
    flex: 1;
    text-align: center;
}
.bank-graphic h3 {
    font-size: 1.5rem;
    color: #d8bfd8;
    margin-bottom: 20px;
}
.bank-icon {
    font-size: 6rem;
    color: #b388eb;
    text-shadow: 0 0 20px rgba(179, 136, 235, 0.7);
}
</style>
</head>
<body>

<div class="login-container">

    <!-- Left: Login Box -->
    <div class="login-box">
        <img src="https://img.icons8.com/ios-filled/100/ffffff/bank.png" alt="Bank Icon"/>
        <h2>Login to TMV Bank</h2>

        <c:if test="${not empty errorMsg}">
            <p style="color:#ff6b6b; font-weight:bold;">${errorMsg}</p>
        </c:if>

        <form action="login" method="post">
            <input type="text" name="username" class="form-control" placeholder="Customer ID" required>
            <input type="password" name="password" class="form-control" placeholder="Password" required>
            <button type="submit" class="btn-login">Login</button>
        </form>

        <a href="register-form">Create New Account</a>
        <a href="#">Forgot Password?</a>
    </div>

    <!-- Right: Bank Graphic -->
    <div class="bank-graphic">
        <h3>Secure Digital Banking</h3>
        <div class="bank-icon">🏦</div>
    </div>

</div>

</body>
</html>
