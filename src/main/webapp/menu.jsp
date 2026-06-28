<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.tap.model.Menu"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Restaurant Menu | LunchBox</title>

<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Plus Jakarta Sans',sans-serif;
}

body{
    background:#f6fbf6;
}

/* HEADER */

.header{
    background:white;
    padding:18px 40px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 2px 10px rgba(0,0,0,.08);
    position:sticky;
    top:0;
    z-index:999;
}

.logo{
    font-size:28px;
    font-weight:800;
}

.logo span{
    color:#16a34a;
}

.cart-btn{
    text-decoration:none;
    background:#16a34a;
    color:white;
    padding:10px 20px;
    border-radius:10px;
    font-weight:600;
}

/* HERO */

.hero{
    background:linear-gradient(135deg,#15803d,#16a34a);
    color:white;
    text-align:center;
    padding:60px 20px;
}

.hero h1{
    font-size:42px;
    font-weight:800;
}

.hero p{
    margin-top:10px;
    opacity:.9;
}

/* CONTENT */

.container{
    max-width:1300px;
    margin:auto;
    padding:40px 20px;
}

.title{
    font-size:30px;
    font-weight:700;
    margin-bottom:30px;
}

/* GRID */

.menu-grid{
    display:grid;
    grid-template-columns:
    repeat(auto-fill,minmax(320px,1fr));
    gap:25px;
}

/* CARD */

.menu-card{
    background:white;
    border-radius:18px;
    overflow:hidden;
    box-shadow:0 4px 15px rgba(0,0,0,.08);
    transition:.3s;
}

.menu-card:hover{
    transform:translateY(-6px);
    box-shadow:0 12px 30px rgba(0,0,0,.15);
}

.menu-image{
    width:100%;
    height:220px;
    object-fit:cover;
}

.card-body{
    padding:18px;
}

.item-name{
    font-size:22px;
    font-weight:700;
    margin-bottom:8px;
}

.description{
    color:#6b7280;
    font-size:14px;
    line-height:1.5;
    margin-bottom:15px;
}

.bottom{
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.price{
    color:#15803d;
    font-size:22px;
    font-weight:800;
}

.available{
    background:#dcfce7;
    color:#15803d;
    padding:6px 12px;
    border-radius:8px;
    font-size:13px;
    font-weight:600;
}

.not-available{
    background:#fee2e2;
    color:#dc2626;
    padding:6px 12px;
    border-radius:8px;
    font-size:13px;
    font-weight:600;
}

.add-btn{
    width:100%;
    margin-top:15px;
    border:none;
    background:#16a34a;
    color:white;
    padding:12px;
    border-radius:10px;
    font-size:15px;
    font-weight:600;
    cursor:pointer;
}

.add-btn:hover{
    background:#15803d;
}

/* RESPONSIVE */

@media(max-width:768px){

    .header{
        padding:15px;
    }

    .hero h1{
        font-size:30px;
    }

    .menu-grid{
        grid-template-columns:1fr;
    }
}

</style>
</head>

<body>

<!-- HEADER -->

<div class="header">

    <div class="logo">
        Lunch<span>Box</span>
    </div>

    <a href="cart.jsp" class="cart-btn">
        View Cart
    </a>

</div>

<!-- HERO -->

<div class="hero">

    <h1>Restaurant Menu</h1>

    <p>
        Choose your favourite dishes
    </p>

</div>

<!-- MENU ITEMS -->

<div class="container">

    <div class="title">
        Available Menu Items
    </div>

    <div class="menu-grid">

<%

List<Menu> menuList =
(List<Menu>)request.getAttribute("menuByRestaurantId");

if(menuList != null && !menuList.isEmpty()){

for(Menu menu : menuList){

%>

<div class="menu-card">

    <img
    src="<%=menu.getImagePath()%>"
    class="menu-image"
    alt="<%=menu.getIteamName()%>">

    <div class="card-body">

        <div class="item-name">

            <%=menu.getIteamName()%>

        </div>

        <div class="description">

            <%=menu.getDescription()%>

        </div>

        <div class="bottom">

            <div class="price">

                ₹<%=menu.getPrice()%>

            </div>

            <%

            if(menu.isAvailable()){

            %>

            <div class="available">

                Available

            </div>

            <%

            }else{

            %>

            <div class="not-available">

                Out of Stock

            </div>

            <%

            }

            %>

        </div>

        <form action="cart" method="post">

            <input type="hidden"
                   name="menuId"
                   value="<%=menu.getMenuId()%>">

            <button
            class="add-btn"
            type="submit">

                Add To Cart

            </button>

        </form>

    </div>

</div>

<%

}

}else{

%>

<h2>No Menu Items Available</h2>

<%

}

%>

    </div>

</div>

</body>
</html>