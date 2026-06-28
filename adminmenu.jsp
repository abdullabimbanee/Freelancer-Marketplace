<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<html>

<head>

<meta charset="UTF-8">

<title>

Admin Menu

</title>

<style>

body{

margin:0;

font-family:Segoe UI,Arial;

background:#eef5ff;

display:flex;

flex-direction:column;

min-height:100vh;

}

.logo{

padding:25px;

text-align:center;

font-size:26px;

font-weight:bold;

color:white;

background:linear-gradient(135deg,#6f42c1,#0d6efd);

box-shadow:0px 5px 15px rgba(0,0,0,.15);

}

.menu{

padding:15px;

flex:1;

}

.menu a{

display:block;

text-decoration:none;

padding:15px 18px;

margin-bottom:12px;

background:white;

color:#333;

font-size:17px;

font-weight:bold;

border-radius:12px;

box-shadow:0px 4px 10px rgba(0,0,0,.08);

transition:.3s;

}

.menu a:hover{

background:#6f42c1;

color:white;

transform:translateX(8px);

}

.footer{

margin-top:auto;

text-align:center;

font-family:Arial;

font-size:11px;

color:gray;

line-height:18px;

padding:12px 0;

background:#eef5ff;

}

</style>

</head>

<body>

<div class="logo">

👨‍💼 Admin Panel

</div>

<div class="menu">

<a href="adminwelcome.jsp" target="f3">

🏠 Dashboard

</a>

<a href="viewusers.jsp" target="f3">

👥 Manage Users

</a>

<a href="viewprojects.jsp" target="f3">

📂 Manage Projects

</a>



<a href="about.jsp" target="f3">

ℹ️ About Us

</a>

<a href="logout.jsp" target="_top">

🚪 Logout

</a>

</div>

<footer>

<div class="footer">

<hr style="width:90%;">

© 2026 Freelancer Marketplace

<br>

Designed & Developed by

<b>

Abdulla Bimbanee

</b>

</div>

</footer>

</body>

</html>