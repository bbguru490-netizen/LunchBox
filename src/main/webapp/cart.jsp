<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.*,com.tap.model.CartItem"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>LunchBox Cart</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}

body{
    background:#f5fff7;
}

.header{
    background:#16a34a;
    color:white;
    padding:20px 40px;
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.header a{
    color:white;
    text-decoration:none;
    font-weight:bold;
}

.container{
    width:90%;
    max-width:1200px;
    margin:30px auto;
}

.cart-card{
    background:white;
    border-radius:15px;
    padding:20px;
    margin-bottom:20px;
    display:flex;
    align-items:center;
    box-shadow:0 4px 15px rgba(0,0,0,.08);
}

.cart-card img{
    width:140px;
    height:120px;
    object-fit:cover;
    border-radius:12px;
}

.details{
    flex:1;
    margin-left:20px;
}

.details h2{
    color:#16a34a;
    margin-bottom:10px;
}

.details p{
    color:#666;
    margin-bottom:10px;
}

.price{
    font-size:18px;
    font-weight:bold;
    color:#16a34a;
}

.quantity-box{
    display:flex;
    align-items:center;
    gap:12px;
    margin-top:12px;
}

.quantity-box a{
    text-decoration:none;
    background:#16a34a;
    color:white;
    padding:6px 14px;
    border-radius:6px;
    font-weight:bold;
}

.quantity-box span{
    font-size:18px;
    font-weight:bold;
}

.remove-btn{
    display:inline-block;
    margin-top:12px;
    color:red;
    text-decoration:none;
    font-weight:bold;
}

.total{
    font-size:24px;
    font-weight:bold;
    color:#16a34a;
}

.summary{
    background:white;
    padding:25px;
    border-radius:15px;
    text-align:center;
    box-shadow:0 4px 15px rgba(0,0,0,.08);
}

.summary h2{
    margin-bottom:15px;
}

.checkout-btn{
    display:inline-block;
    margin-top:15px;
    background:#16a34a;
    color:white;
    text-decoration:none;
    padding:12px 25px;
    border-radius:10px;
    font-weight:bold;
}

.empty{
    background:white;
    padding:60px;
    text-align:center;
    border-radius:15px;
}
.cart-card{
    position:relative;
}

.remove-btn{
    position:absolute;
    top:15px;
    right:15px;

    width:30px;
    height:30px;

    border-radius:50%;

    background:#ef4444;
    color:white;

    text-decoration:none;

    display:flex;
    justify-content:center;
    align-items:center;

    font-weight:bold;
}

</style>

</head>
<body>

<div class="header">

    <h1>🛒 LunchBox Cart</h1>

    <a href="callrestaurantServlet">
        Continue Shopping
    </a>

</div>

<div class="container">

<%

HashMap<Integer, CartItem> cart =
(HashMap<Integer, CartItem>)session.getAttribute("cart");

double grandTotal = 0;

if(cart != null && !cart.isEmpty()){

for(CartItem item : cart.values()){

double itemTotal =
item.getMenu().getPrice() * item.getQuantity();

grandTotal += itemTotal;

%>

<div class="cart-card">

    <img src="<%=item.getMenu().getImagePath()%>"
         alt="<%=item.getMenu().getIteamName()%>">

    <div class="details">

        <h2>
            <%=item.getMenu().getIteamName()%>
        </h2>

        <p>
            <%=item.getMenu().getDescription()%>
        </p>

        <div class="price">
            ₹ <%=item.getMenu().getPrice()%>
        </div>

        <div class="quantity-box">

            <a href="cart?action=decrease&menuId=<%=item.getMenu().getMenuId()%>">
                -
            </a>

            <span>
                <%=item.getQuantity()%>
            </span>

            <a href="cart?action=increase&menuId=<%=item.getMenu().getMenuId()%>">
                +
            </a>

        </div>

       <a class="remove-btn"
   href="cart?action=remove&menuId=<%=item.getMenu().getMenuId()%>">

    ✖

</a>
    </div>

    <div class="total">

        ₹ <%=itemTotal%>

    </div>

</div>

<%
}
%>

<div class="summary">

    <h2>
        Grand Total : ₹ <%=grandTotal%>
    </h2>

    <a href="checkout.jsp" class="checkout-btn">
        Proceed To Checkout
    </a>

</div>

<%
}else{
%>

<div class="empty">

    <h2>Your Cart Is Empty 😔</h2>

</div>

<%
}
%>

</div>

</body>
</html>