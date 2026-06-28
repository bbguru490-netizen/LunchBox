<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Lunch Box | register page</title>
<style type="text/css">


body {
    margin: 0;
    font-family: Arial, sans-serif;

    background-image: url("lunch-box.png");
    background-size: 100% 100%;
    background-position: center;
    background-repeat: no-repeat;

    width: 100%;
    min-height: 100vh;
    background-color: black;
}

/* move box to right side */
.register-box {
    width: 350px;
    background: white;
    padding: 45px;
    border-radius: 25px;
    box-shadow: 0 0 20px rgba(0, 0, 0, 0.25);

    position: absolute;
    right: 80px;
    top: 50%;
    transform: translateY(-50%);
    
    
}

h2 {
    text-align: center;
    color: #0b8f3a;
    font-size: 38px;
    margin-bottom: 10px;
}

h3 {
    text-align: center;
    margin-bottom: 30px;
    font-size: 22px;
    color: #333;
}

label {
    color: #0b8f3a;
    font-weight: bold;
    display: block;
    margin-top: 18px;
}

input {
    width: 100%;
    padding: 14px;
    margin-top: 8px;
    border: 1px solid #ccc;
    border-radius: 8px;
    outline: none;
    box-sizing: border-box;
}

input:focus {
    border: 2px solid #12b84f;
}

.btn {
    width: 100%;
    margin-top: 28px;
    padding: 15px;
    background: #0b8f3a;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 17px;
    cursor: pointer;
}

.btn:hover {
    background: #06752e;
}


</style>

</head>
<body>

<div class="register-box">

    <h2>Lunch Box </h2>
   
    <h3>Create your Account</h3>

    <form action="callingregisterservlet" method="post">

        <label>Name</label>
        <input type="text" name="name" placeholder="Enter your name" required>

        <label>Email</label>
        <input type="email" name="email" placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password" name="password" placeholder="Enter password" required>

        <input type="submit" value="Register" class="btn">
        
        <p style="text-align:center; margin-top:15px;">
    Already have an account?
    <a href="login.jsp" style="color:#0b8f3a; font-weight:bold;">Login</a>
</p>

</form>
</div>
</body>
</html>
