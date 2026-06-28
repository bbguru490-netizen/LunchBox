<%@ page import="com.tap.model.register"%>

<%
register user =
(register)session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}

String name =
(user.getName() == null || user.getName().trim().isEmpty())
? "User"
: user.getName();

String email =
(user.getEmail() == null)
? "Not Available"
: user.getEmail();

String firstLetter =
name.substring(0,1).toUpperCase();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Profile | LunchBox</title>

<link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Plus Jakarta Sans',sans-serif;
}

body{
    background:#f4f7f4;
    min-height:100vh;
}

/* HEADER */

.header{
    background:white;
    padding:20px 50px;
    box-shadow:0 2px 10px rgba(0,0,0,.08);
}

.logo{
    display:flex;
    align-items:center;
    gap:12px;
}

.logo-icon{
    width:50px;
    height:50px;
    background:#16a34a;
    color:white;
    border-radius:14px;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:26px;
}

.logo-text{
    font-size:32px;
    font-weight:800;
    color:#111827;
}

.logo-text span{
    color:#16a34a;
}

/* PROFILE */

.profile-container{
    max-width:850px;
    margin:50px auto;
    padding:20px;
}

.profile-card{
    background:white;
    border-radius:30px;
    overflow:hidden;
    box-shadow:0 10px 30px rgba(0,0,0,.1);
}

/* TOP */

.profile-header{
    background:linear-gradient(135deg,#16a34a,#22c55e);
    padding:60px;
    text-align:center;
    color:white;
}

.avatar{
    width:130px;
    height:130px;
    background:white;
    color:#16a34a;
    border-radius:50%;
    margin:auto;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:55px;
    font-weight:bold;
}

.profile-header h1{
    margin-top:20px;
    font-size:38px;
}

.profile-header p{
    margin-top:10px;
    font-size:18px;
    opacity:.9;
}

/* BODY */

.profile-body{
    padding:40px;
}

.info-box{
    background:#f9fafb;
    border:1px solid #e5e7eb;
    border-radius:18px;
    padding:22px;
    margin-bottom:20px;
    box-shadow:0 3px 10px rgba(0,0,0,.05);
}

.label{
    color:#6b7280;
    font-size:14px;
    margin-bottom:10px;
}

.value{
    font-size:22px;
    font-weight:600;
    color:#111827;
}

/* BUTTONS */

.buttons{
    margin-top:40px;
    display:flex;
    justify-content:center;
    gap:20px;
    flex-wrap:wrap;
}

.btn{
    padding:15px 35px;
    border-radius:14px;
    text-decoration:none;
    color:white;
    font-weight:700;
    transition:.3s;
}

.btn:hover{
    transform:translateY(-3px);
}

.home-btn{
    background:#16a34a;
}

.home-btn:hover{
    background:#15803d;
}

.logout-btn{
    background:#dc2626;
}

.logout-btn:hover{
    background:#b91c1c;
}

.order-btn{
    background:#2563eb;
}

.order-btn:hover{
    background:#1d4ed8;
}

/* MOBILE */

@media(max-width:768px){

    .header{
        padding:20px;
    }

    .profile-header{
        padding:40px 20px;
    }

    .profile-header h1{
        font-size:30px;
    }

    .buttons{
        flex-direction:column;
    }

    .btn{
        text-align:center;
    }
}

</style>
</head>

<body>

<header class="header">

    <div class="logo">

        <div class="logo-icon">
            :)
        </div>

        <div class="logo-text">
            Lunch<span>Box</span>
        </div>

    </div>

</header>

<div class="profile-container">

    <div class="profile-card">

        <div class="profile-header">

            <div class="avatar">
                <%=firstLetter%>
            </div>

            <h1>
                <%=name%>
            </h1>

            <p>
                <---- Welcome Back to LunchBox ---->
            </p>

        </div>

        <div class="profile-body">

            <div class="info-box">

                <div class="label">
                     Full Name
                </div>

                <div class="value">
                    <%=name%>
                </div>

            </div>

            <div class="info-box">

                <div class="label">
                     Email Address
                </div>

                <div class="value">
                    <%=email%>
                </div>

            </div>

            <div class="info-box">

                <div class="label">
                     Password
                </div>

                <div class="value">
                    ********
                </div>

            </div>

            <div class="buttons">

                <a href="callrestaurantServlet"
                   class="btn home-btn">
                     Home
                </a>

               <a href="<%=request.getContextPath()%>/myOrders"
   class="btn order-btn">
    My Orders
</a>

     <a href="<%=request.getContextPath()%>/logoutServlet"
   class="btn logout-btn">
    Logout
</a>

            </div>

        </div>

    </div>

</div>

</body>
</html>