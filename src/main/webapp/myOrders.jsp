<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.*"%>
<%@ page import="com.tap.model.Order"%>

<%
List<Order> orders =
(List<Order>)request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders</title>

<style>

body{
    margin:0;
    font-family:'Segoe UI';
    background:#f4f7f4;
}

.header{
    background:#16a34a;
    color:white;
    padding:25px;
    text-align:center;
}

.container{
    width:90%;
    max-width:1000px;
    margin:40px auto;
}

.order-card{
    background:white;
    padding:25px;
    border-radius:20px;
    box-shadow:0 5px 15px rgba(0,0,0,.08);
    margin-bottom:25px;
}

.top{
    display:flex;
    justify-content:space-between;
    margin-bottom:20px;
}

.order-id{
    font-size:22px;
    color:#16a34a;
    font-weight:bold;
}

.status{
    background:#dcfce7;
    color:#15803d;
    padding:8px 18px;
    border-radius:20px;
    font-weight:bold;
}

.row{
    margin:12px 0;
    color:#555;
}

.amount{
    color:#16a34a;
    font-size:28px;
    font-weight:bold;
}

.empty{
    text-align:center;
    margin-top:100px;
}

.btn{
    background:#16a34a;
    color:white;
    text-decoration:none;
    padding:15px 25px;
    border-radius:12px;
}

</style>
</head>

<body>

<div class="header">
    <h1>🛒 My Orders</h1>
</div>

<div class="container">

<%
if(orders != null &&
   !orders.isEmpty()){

for(Order order : orders){
%>

<div class="order-card">

    <div class="top">

        <div class="order-id">
            Order #<%=order.getOrderId()%>
        </div>

        <div class="status">
            <%=order.getStatus()%>
        </div>

    </div>

    <div class="row">
        📅 Order Date :
        <%=order.getOrderDate()%>
    </div>

    <div class="row">
        💳 Payment :
        <%=order.getPayment()%>
    </div>

    <div class="row">
        Restaurant ID :
        <%=order.getRestaurantId()%>
    </div>

    <div class="amount">
        ₹<%=order.getTotalAmount()%>
    </div>

</div>

<%
}
}
else{
%>

<div class="empty">

    <h2>No Orders Yet</h2>

    <br>

    <a href="callrestaurantServlet"
       class="btn">
       Order Food
    </a>

</div>

<%
}
%>

</div>

</body>
</html>