<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Lunch Box | Login</title>

<style>

:root{
    --primary:#0b8f3a;
    --primary-dark:#06752e;
    --white:#ffffff;
    --light:#f4fff4;
    --text:#333;
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#f7fff8,#ffffff);
    padding:20px;
    overflow:hidden;
    position:relative;
}

.login-wrapper{
    width:900px;          /* reduce from 1100px */
    max-width:95%;
    margin:0 auto;        /* IMPORTANT: centers and removes extra right space */
    display:flex;
    justify-content:center;
    align-items:stretch;
    border-radius:25px;
}
/* LEFT PANEL */

.brand-panel{
    width:45%;
    background:linear-gradient(145deg,#0b8f3a,#18c45c);
    color:white;
    position:relative;
    padding:60px 45px;
    overflow:hidden;
}

.brand-panel::before{
    content:"🍽️";
    position:absolute;
    font-size:280px;
    right:-30px;
    bottom:-20px;
    opacity:0.08;
}

.brand-content{
    position:relative;
    z-index:2;
}

.logo{
    font-size:38px;
    font-weight:bold;
    margin-bottom:60px;
}

.logo span{
    color:#d9ffe6;
}

.brand-panel h1{
    font-size:48px;
    margin-bottom:20px;
}
.form-panel,
.brand-panel{
    flex-shrink:0;
}

.feature{
    margin-top:40px;
}

.feature-box{
    margin-top:15px;
    padding:15px;
    background:rgba(255,255,255,0.12);
    border-radius:12px;
}

/* RIGHT PANEL */

.form-panel{
    width:55%;
    display:flex;
    justify-content:center;
    align-items:center;
    background:white;
}

.login-card{
    width:420px;
    position:relative;
    overflow:hidden;
    background:white;
    padding:20px;
    border-radius:20px;
}

/* WATERMARK */

.login-card::before{
    content:"Lunch Box";
    position:absolute;
    top:50%;
    left:50%;
    transform:translate(-50%,-50%) rotate(-25deg);
    font-size:85px;
    font-weight:bold;
    color:#0b8f3a;
    opacity:0.04;
    z-index:0;
    white-space:nowrap;
}

.form-logo,
.login-card h2,
.subtitle,
form,
.register-text{
    position:relative;
    z-index:1;
}

.form-logo{
    width:75px;
    height:75px;
    background:#e9fff0;
    color:#0b8f3a;
    display:flex;
    justify-content:center;
    align-items:center;
    border-radius:18px;
    font-size:38px;
    margin:0 auto 20px;
}

.login-card h2{
    text-align:center;
    color:#222;
    font-size:34px;
}

.subtitle{
    text-align:center;
    color:#777;
    margin:10px 0 30px;
}

.form-group{
    margin-bottom:20px;
}

.form-group label{
    display:block;
    margin-bottom:8px;
    font-weight:bold;
    color:#333;
}

.form-group input{
    width:100%;
    padding:15px;
    border:1px solid #ccc;
    border-radius:12px;
    outline:none;
}

.form-group input:focus{
    border-color:#0b8f3a;
}

.form-options{
    display:flex;
    justify-content:space-between;
    margin-bottom:25px;
    font-size:14px;
}

.form-options a{
    text-decoration:none;
    color:#0b8f3a;
    font-weight:bold;
}

.login-btn{
    width:100%;
    padding:15px;
    background:#0b8f3a;
    color:white;
    border:none;
    border-radius:12px;
    font-size:17px;
    cursor:pointer;
}

.login-btn:hover{
    background:#06752e;
}

.register-text{
    margin-top:25px;
    text-align:center;
    color:#666;
}

.register-text a{
    color:#0b8f3a;
    font-weight:bold;
    text-decoration:none;
}


/* Decorative Food Elements */

.leaf,
.tomato,
.dot{
    position:absolute;
    z-index:0;
}

.leaf{
    color:#18a34a;
    font-size:60px;
    opacity:0.35;
}

.leaf1{
    top:40px;
    left:80px;
    transform:rotate(-20deg);
}

.leaf2{
    top:100px;
    right:120px;
    transform:rotate(30deg);
}

.leaf3{
    bottom:80px;
    left:120px;
    transform:rotate(-40deg);
}

.leaf4{
    bottom:60px;
    right:100px;
    transform:rotate(20deg);
}

.tomato{
    font-size:45px;
    opacity:0.5;
}

.tomato1{
    top:250px;
    left:150px;
}

.tomato2{
    bottom:180px;
    right:180px;
}

.dot{
    color:#0b8f3a;
    font-size:40px;
    opacity:0.2;
}

.dot1{
    top:80px;
    left:50%;
}

.dot2{
    bottom:100px;
    left:45%;
}

.login-wrapper{
    position:relative;
    z-index:2;
}

/* MOBILE */

@media(max-width:900px){

   .login-wrapper{
    width:100%;
    display:flex;
    justify-content:center;
    align-items:center;
    background:transparent;
    box-shadow:none;
}

    .brand-panel,
    .form-panel{
    width:100%;
    display:flex;
    justify-content:center;
    align-items:center;
    background:transparent;
}
    .brand-panel{
        padding:40px 25px;
    }

    .brand-panel h1{
        font-size:36px;
    }

    .form-panel{
        padding:40px 20px;
    }

    .login-card{
    width:150px;
    background:white;
    padding:20px;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,0.15);
    position:relative;
}
}

</style>
</head>

<body>


<div class="leaf leaf1">🍃</div>
<div class="leaf leaf2">🍃</div>
<div class="leaf leaf3">🍃</div>
<div class="leaf leaf4">🍃</div>

<div class="tomato tomato1">🍅</div>
<div class="tomato tomato2">🍅</div>

<div class="dot dot1">⋮</div>
<div class="dot dot2">⋮</div>

<div class="login-wrapper">

 

    <div class="form-panel">

        <div class="login-card">

            <div class="form-logo">🍽️</div>

            <h2>Login</h2>

            <p class="subtitle">
                Sign in to continue to Lunch Box
            </p>
            
            <%
String error = (String) request.getAttribute("error");
if(error != null){
%>

<p style="color:red; text-align:center; margin-bottom:15px;">
    <%= error %>
</p>

<%
}
%>

            <form action="callingloginservlet" method="post">

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email"
                           name="email"
                           placeholder="Enter your email"
                           required>
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password"
                           name="password"
                           placeholder="Enter your password"
                           required>
                </div>

                <div class="form-options">
                    <label>
                        <input type="checkbox">
                        Remember Me
                    </label>

                    <a href="#">Forgot Password?</a>
                </div>

                <button type="submit" class="login-btn">
                    Login
                </button>

            </form>

            <div class="register-text">
                New User?
                <a href="register.jsp">Create Account</a>
            </div>

        </div>

    </div>

</div>

</body>
</html>