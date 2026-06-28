<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success | LunchBox</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:#f4fff6;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.success-card{
    background:white;
    padding:50px;
    border-radius:20px;
    text-align:center;
    box-shadow:0 8px 20px rgba(0,0,0,.1);
    width:500px;
}

.icon{
    font-size:80px;
    margin-bottom:20px;
}

h1{
    color:#16a34a;
    margin-bottom:15px;
}

p{
    color:#666;
    margin-bottom:25px;
    font-size:18px;
}

.btn{
    display:inline-block;
    text-decoration:none;
    background:#16a34a;
    color:white;
    padding:12px 25px;
    border-radius:10px;
    font-weight:bold;
}

.btn:hover{
    background:#15803d;
}

</style>

</head>
<body>

<div class="success-card">

    <div class="icon">🎉</div>

    <h1>Order Placed Successfully!</h1>

    <p>
        Thank you for ordering with LunchBox.
        Your food is being prepared.
    </p>

    <a href="callrestaurantServlet" class="btn">
        Order More Food
    </a>

</div>

</body>
</html>