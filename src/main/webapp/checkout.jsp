<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.tap.model.CartItem"%>

<%
HashMap<Integer, CartItem> cart =
(HashMap<Integer, CartItem>)session.getAttribute("cart");

double itemTotal = 0;

if(cart != null){

    for(CartItem item : cart.values()){

        itemTotal +=
        item.getMenu().getPrice() * item.getQuantity();

    }
}

double deliveryFee = 40;
double grandTotal = itemTotal + deliveryFee;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Checkout | LunchBox</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:#f4fff6;
    padding:30px;
}

.header{
    text-align:center;
    margin-bottom:30px;
}

.header h1{
    color:#16a34a;
    font-size:40px;
}

.header p{
    color:#666;
}

.checkout-container{
    max-width:1200px;
    margin:auto;
    display:flex;
    gap:25px;
}

.left-panel{
    flex:2;
    background:white;
    padding:25px;
    border-radius:20px;
    box-shadow:0 5px 15px rgba(0,0,0,.08);
}

.right-panel{
    flex:1;
}

.section-title{
    color:#16a34a;
    margin-bottom:15px;
}

textarea{
    width:100%;
    height:120px;
    border:1px solid #ddd;
    border-radius:12px;
    padding:15px;
    resize:none;
    font-size:15px;
}

.location-btn{
    margin-top:15px;
    padding:12px 20px;
    border:none;
    background:#16a34a;
    color:white;
    border-radius:10px;
    cursor:pointer;
    font-size:15px;
}

.location-btn:hover{
    background:#15803d;
}

.map-box{
    margin-top:20px;
    height:250px;
    border-radius:15px;
    background:#e8f5e9;
    display:flex;
    justify-content:center;
    align-items:center;
    flex-direction:column;
    color:#15803d;
}

.summary-card,
.payment-card{
    background:white;
    padding:25px;
    border-radius:20px;
    margin-bottom:20px;
    box-shadow:0 5px 15px rgba(0,0,0,.08);
}

.summary-card h2,
.payment-card h2{
    color:#16a34a;
    margin-bottom:15px;
}

.summary-card p{
    margin:10px 0;
}

.summary-card hr{
    margin:15px 0;
}

.payment-card label{
    display:block;
    margin:12px 0;
    font-size:16px;
}

.place-order-btn{
    width:100%;
    padding:15px;
    border:none;
    background:#16a34a;
    color:white;
    font-size:18px;
    border-radius:12px;
    cursor:pointer;
    font-weight:bold;
}

.place-order-btn:hover{
    background:#15803d;
}

@media(max-width:900px){

.checkout-container{
    flex-direction:column;
}

}

</style>

</head>
<body>

<div class="header">
    <h1>🍽️ LunchBox Checkout</h1>
    <p>Confirm your order and delivery details</p>
</div>

<form action="checkout" method="post">

<div class="checkout-container">

    <!-- LEFT SIDE -->

    <div class="left-panel">

        <h2 class="section-title">📍 Delivery Address</h2>

        <textarea
            name="address"
            placeholder="Enter your complete delivery address..."
            required></textarea>

        <button
            type="button"
            class="location-btn">
            📌 Use Current Location
        </button>

        <div class="map-box">
            <h2>🗺️ Map Preview</h2>
            <p>Current location will appear here</p>
        </div>

    </div>

    <!-- RIGHT SIDE -->

    <div class="right-panel">

       <div class="summary-card">

    <h2>🛒 Order Summary</h2>

<%

if(cart != null && !cart.isEmpty()){

    for(CartItem item : cart.values()){

        double total =
        item.getMenu().getPrice() * item.getQuantity();

%>

    <div style="display:flex;justify-content:space-between;margin:10px 0;">

        <span>
            <%=item.getMenu().getIteamName()%>
            x
            <%=item.getQuantity()%>
        </span>

        <span>
            ₹<%=total%>
        </span>

    </div>

<%
    }
}
%>

    <hr>

    <p style="display:flex;justify-content:space-between;">
        <span>Items Total</span>
        <span>₹<%=itemTotal%></span>
    </p>

    <p style="display:flex;justify-content:space-between;">
        <span>Delivery Fee</span>
        <span>₹<%=deliveryFee%></span>
    </p>

    <hr>

    <h3 style="display:flex;justify-content:space-between;color:#16a34a;">
        <span>Total Amount</span>
        <span>₹<%=grandTotal%></span>
    </h3>

</div>

        <div class="payment-card">

            <h2>💳 Payment Method</h2>

            <label>
                <input type="radio"
                       name="payment"
                       value="Cash On Delivery"
                       required>
                Cash On Delivery
            </label>

            <label>
                <input type="radio"
                       name="payment"
                       value="UPI">
                UPI
            </label>

            <label>
                <input type="radio"
                       name="payment"
                       value="Card">
                Credit / Debit Card
            </label>

        </div>

        <button
            class="place-order-btn"
            type="submit">

            🚀 Place Order

        </button>

    </div>

</div>

</form>

<script>

document.querySelector(".location-btn")
.addEventListener("click", function(){

    if(navigator.geolocation){

        navigator.geolocation.getCurrentPosition(
            function(position){

                document.querySelector(".map-box").innerHTML =
                "<h2>📍 Location Found</h2>" +
                "<p>Latitude : "
                + position.coords.latitude +
                "</p><p>Longitude : "
                + position.coords.longitude +
                "</p>";

            }
        );

    }else{

        alert("Geolocation is not supported");

    }

});

</script>

</body>
</html>