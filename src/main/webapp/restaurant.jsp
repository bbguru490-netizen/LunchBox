<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.restaurant"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Lunch Box – Restaurants Near You</title>

<link rel="preconnect" href="https://fonts.googleapis.com">

<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link
	href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@3.10.0/dist/tabler-icons.min.css">

<link rel="stylesheet" href="css/restaurant.css">

<style type="text/css">
/* ==========================
   ROOT
========================== */

:root{
    --green:#16a34a;
    --green-dark:#15803d;
    --light:#f5f7f5;
    --white:#fff;
    --gray:#6b7280;
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Plus Jakarta Sans',sans-serif;
}

body{
    background:#f4f7f4;
    color:#111827;
}

/* ================= HEADER ================= */

.header{
    background:white;
    box-shadow:0 2px 10px rgba(0,0,0,.08);
    position:sticky;
    top:0;
    z-index:999;
}

.header-inner{
    max-width:1400px;
    margin:auto;
    padding:18px 30px;
    display:flex;
    align-items:center;
    justify-content:space-between;
    gap:30px;
}

.logo{
    display:flex;
    align-items:center;
    gap:12px;
    text-decoration:none;
}

.logo-icon{
    width:45px;
    height:45px;
    background:var(--green);
    color:white;
    border-radius:12px;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:22px;
}

.logo-text{
    font-size:32px;
    font-weight:800;
    color:#111827;
}

.logo-text span{
    color:var(--green);
}

.search-bar{
    flex:1;
    position:relative;
}

.search-bar input{
    width:100%;
    height:50px;
    border:1px solid #ddd;
    border-radius:30px;
    padding-left:50px;
    font-size:15px;
    outline:none;
}

.search-bar input:focus{
    border-color:var(--green);
}

.search-icon{
    position:absolute;
    top:50%;
    left:18px;
    transform:translateY(-50%);
    color:#777;
}

.nav-links{
    display:flex;
    align-items:center;
    gap:25px;
}

.nav-links a{
    text-decoration:none;
    color:#333;
    font-weight:600;
    font-size:16px;
}

.nav-links a:hover{
    color:var(--green);
}

/* ================= CONTENT ================= */

.content{
    max-width:1400px;
    margin:auto;
    padding:40px 30px;
}

.section-title{
    font-size:40px;
    font-weight:800;
    margin-bottom:40px;
}

/* ================= RESTAURANT GRID ================= */

.rest-grid{
    display:grid;
    grid-template-columns:repeat(auto-fit,320px);
    justify-content:center;
    gap:30px;
    margin-top:30px;
}

.rest-grid a{
    text-decoration:none;
    color:inherit;
    display:block;
}

.card{
    width:320px;
    background:white;
    border-radius:20px;
    overflow:hidden;
    box-shadow:0 5px 20px rgba(0,0,0,.08);
    transition:.3s;
}

.card:hover{
    transform:translateY(-10px);
    box-shadow:0 12px 30px rgba(0,0,0,.15);
}

.card-img{
    height:220px;
    position:relative;
    overflow:hidden;
}

.card-img img{
    width:100%;
    height:100%;
    object-fit:cover;
    display:block;
}

.discount-badge{
    position:absolute;
    top:15px;
    left:15px;
    background:#16a34a;
    color:white;
    padding:8px 14px;
    border-radius:20px;
    font-size:12px;
    font-weight:bold;
}

.card-body{
    padding:20px;
}

.card-row-1{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:12px;
}

.rest-name{
    font-size:22px;
    font-weight:700;
}

.rating-box{
    background:#dcfce7;
    color:#15803d;
    padding:6px 12px;
    border-radius:10px;
    font-weight:bold;
}

.cuisine-line{
    color:#6b7280;
    margin-bottom:10px;
}

.meta-line{
    color:#4b5563;
    margin-bottom:8px;
    font-size:14px;
}

.card-footer{
    border-top:1px solid #eee;
    padding:15px;
    display:flex;
    justify-content:flex-end;
}

.order-now-btn{
    background:#16a34a;
    color:white;
    border:none;
    padding:10px 20px;
    border-radius:10px;
    cursor:pointer;
}
.order-now-btn:hover{
    background:var(--green-dark);
}

/* ================= PAGINATION ================= */

.pagination{
    margin-top:50px;
    display:flex;
    justify-content:center;
    gap:12px;
}

.pg{
    width:45px;
    height:45px;
    border:none;
    border-radius:10px;
    background:white;
    box-shadow:0 2px 8px rgba(0,0,0,.08);
    cursor:pointer;
}

.pg.active{
    background:var(--green);
    color:white;
}

/* ================= MOBILE ================= */

@media(max-width:900px){

    .header-inner{
        flex-direction:column;
        align-items:stretch;
    }

    .nav-links{
        justify-content:center;
        flex-wrap:wrap;
    }

    .section-title{
        font-size:30px;
    }

    .rest-grid{
        grid-template-columns:1fr;
    }

    .card{
        width:100%;
    }
}

/* ================= FOOTER ================= */

.footer{
    background:#111827;
    color:white;
    margin-top:80px;
}

.footer-container{
    max-width:1400px;
    margin:auto;
    padding:60px 30px;
    display:grid;
    grid-template-columns:
        repeat(auto-fit,minmax(250px,1fr));
    gap:40px;
}

.footer-section h2,
.footer-section h3{
    color:#22c55e;
    margin-bottom:20px;
}

.footer-section p{
    color:#d1d5db;
    line-height:1.8;
    margin-bottom:12px;
}

.footer-section a{
    display:block;
    text-decoration:none;
    color:#d1d5db;
    margin-bottom:12px;
    transition:.3s;
}

.footer-section a:hover{
    color:#22c55e;
}

.social-icons{
    display:flex;
    gap:15px;
    margin-top:15px;
}

.social-icons a{
    width:45px;
    height:45px;
    background:#1f2937;
    border-radius:50%;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:22px;
}

.social-icons a:hover{
    background:#22c55e;
}

.footer-bottom{
    border-top:1px solid #374151;
    text-align:center;
    padding:20px;
    color:#9ca3af;
}

</style>




</head>

<header class="header">

    <div class="header-inner">

        <!-- Logo -->
        <a href="callrestaurantServlet" class="logo">
            <div class="logo-icon">🍽️</div>
            <span class="logo-text">
                Lunch<span>Box</span>
            </span>
        </a>

        <!-- Search Bar -->
        <form class="search-bar"
              action="searchRestaurant"
              method="get">

            <input
                type="text"
                name="search"
                placeholder="Search restaurants...">

        </form>

        <!-- Navigation -->
        <div class="nav-links">

            <a href="callrestaurantServlet">
                Home
            </a>

            <a href="callrestaurantServlet">
                All Restaurants
            </a>

            <a href="profile.jsp">
                My Profile
            </a>

            <a href="cart.jsp">
                🛒 Cart
            </a>

        </div>

    </div>

</header>



<main class="content">

	<div class="section-header">

		<div>

			<span class="section-title"> Restaurants Near You </span>

		</div>

	</div>

	<div class="rest-grid">

<%
List<restaurant> allRestaurants =
(List<restaurant>) request.getAttribute("allRestaurant");

if(allRestaurants != null && !allRestaurants.isEmpty()){

    for(restaurant res : allRestaurants){
%>

<a href="menu?RestaurantID=<%=res.getRestaurantId()%>">

    <article class="card">

        <div class="card-img">

            <img
                src="<%=res.getImagePath()%>"
                alt="<%=res.getName()%>">

            <div class="discount-badge">
                20% OFF
            </div>

        </div>

        <div class="card-body">

            <div class="card-row-1">

                <h3 class="rest-name">
                    <%=res.getName()%>
                </h3>

                <div class="rating-box">
                    ⭐ <%=res.getRating()%>
                </div>

            </div>

            <div class="cuisine-line">
                <%=res.getCuisineType()%>
            </div>

            <div class="meta-line">
                🕒 <%=res.getDeliveryTime()%> mins
            </div>

            <div class="meta-line">
                📍 <%=res.getAddress()%>
            </div>

        </div>

        <div class="card-footer">

            <button class="order-now-btn">
                View Menu
            </button>

        </div>

    </article>

</a>

<%
    }
}
else{
%>

<h2>No Restaurants Found</h2>

<%
}
%>

</div>
	

<footer class="footer">

    <div class="footer-container">

        <div class="footer-section">

            <h2>🍽️ LunchBox</h2>

            <p>
                Delicious food delivered to your doorstep.
                Discover your favourite restaurants and
                enjoy fast delivery.
            </p>

        </div>

        <div class="footer-section">

            <h3>Quick Links</h3>

            <a href="callrestaurantServlet">Home</a>
            <a href="callrestaurantServlet">Restaurants</a>
            <a href="cart.jsp">Cart</a>
            <a href="profile.jsp">My Profile</a>

        </div>

        <div class="footer-section">

            <h3>Contact Us</h3>

            <p>📍 Bengaluru, Karnataka</p>
            <p>📞 +91 8072451937</p>
            <p>📧 guruprakashb05@gmail.com</p>

        </div>

        <div class="footer-section">

            <h3>Follow Us</h3>

            <div class="social-icons">

                <a href="https://www.linkedin.com/in/guruprakashbm">📘</a>
                <a href="#">📸</a>
                <a href="#">🐦</a>
                <a href="#">▶️</a>

            </div>

        </div>

    </div>

    <div class="footer-bottom">

        © 2026 LunchBox. All Rights Reserved.

    </div>

</footer>




</main>

</body>

</html>