<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>TMV Bank of India - Welcome</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    margin: 0;
    padding: 0;
    height: 100vh;
    background: radial-gradient(circle at 30% 30%, #1a093f, #0d0d2b);
    font-family: 'Segoe UI', sans-serif;
    color: white;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Container */
.container-welcome {
    display: flex;
    justify-content: center;
    align-items: center;
    width: 90%;
    max-width: 1100px;
}

/* Left Section */
.welcome-text {
    flex: 1;
    padding: 30px;
}
.welcome-text h1 {
    font-size: 2.8rem;
    font-weight: bold;
    background: linear-gradient(to right, #7b2ff7, #f107a3);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    margin-bottom: 20px;
}
.welcome-text p {
    font-size: 1.2rem;
    color: #cbbde2;
    margin-bottom: 30px;
}

/* Buttons */
.btn-purple {
    background: linear-gradient(to right, #7b2ff7, #f107a3);
    border: none;
    color: white;
    font-weight: bold;
    padding: 12px 28px;
    border-radius: 25px;
    margin: 10px;
    transition: 0.3s;
    text-decoration: none;
    display: inline-block;
}
.btn-purple:hover {
    transform: scale(1.05);
    box-shadow: 0px 5px 20px rgba(241, 7, 163, 0.6);
}

/* Right Illustration */
.illustration {
    flex: 1;
    text-align: center;
}
.illustration img {
    max-width: 350px;
    animation: float 3s infinite ease-in-out;
}
@keyframes float {
    0% { transform: translateY(0px); }
    50% { transform: translateY(-15px); }
    100% { transform: translateY(0px); }
}
</style>
</head>
<body>

<div class="container-welcome">
    <!-- Left Welcome Text -->
    <div class="welcome-text">
        <h1>Welcome to TMV Bank of India</h1>
        <p>Your trusted digital banking partner.<br>
           Simple • Secure • Smart.</p>
        <a href="login-page" class="btn-purple">Login</a>
       
    </div>

    <!-- Right Illustration -->
    <div class="illustration">
        <img src="https://img.icons8.com/external-flaticons-flat-flat-icons/512/external-online-banking-banking-flaticons-flat-flat-icons.png" alt="Bank Illustration"/>
    </div>
</div>

</body>
</html>
