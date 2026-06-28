<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%

String username=(String)session.getAttribute("username");
String role=(String)session.getAttribute("role");

if(username==null)
{
    username="Guest";
}

if(role==null)
{
    role="User";
}

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>

Freelancer Marketplace

</title>

<style>

*{

margin:0;

padding:0;

box-sizing:border-box;

font-family:Segoe UI,Arial,sans-serif;

}

body{

margin:0;

background:#f4f7fc;

}

.header{

height:100%;

background:linear-gradient(135deg,#0d6efd,#4f46e5);

display:flex;

justify-content:space-between;

align-items:center;

padding:18px 30px;

box-shadow:0px 5px 18px rgba(0,0,0,.18);

color:white;

}

.left{

display:flex;

flex-direction:column;

}

.logo{

font-size:34px;

font-weight:bold;

letter-spacing:1px;

}

.tagline{

font-size:14px;

opacity:.9;

margin-top:3px;

}

.center{

text-align:center;

flex:1;

}

.title{

font-size:34px;

font-weight:bold;

letter-spacing:1px;

}

.subtitle{

font-size:15px;

margin-top:5px;

opacity:.95;

}

.right{

display:flex;

align-items:center;

gap:15px;

}

.user-card{

background:rgba(255,255,255,.12);

padding:6px 9px;

border-radius:15px;

border:1px solid rgba(255,255,255,.25);

backdrop-filter:blur(8px);

text-align:left;

min-width:180px;

}

.username{

font-size:20px;

font-weight:bold;

margin-bottom:5px;

}

.role{

display:inline-block;

background:#198754;

padding:4px 12px;

border-radius:20px;

font-size:12px;

font-weight:bold;

color:white;

margin-top:4px;

}

.welcome-text{

font-size:14px;

opacity:.9;

}

.username{

font-size:20px;

font-weight:bold;

margin-top:3px;

}

.role{

display:inline-block;

margin-top:8px;

padding:6px 14px;

background:rgba(255,255,255,.18);

border:1px solid rgba(255,255,255,.30);

border-radius:25px;

font-size:13px;

font-weight:bold;

backdrop-filter:blur(8px);

}

.date{

margin-top:8px;

font-size:12px;

opacity:.9;

}

.logout{

background:#dc3545;

color:white;

padding:12px 22px;

border-radius:30px;

text-decoration:none;

font-weight:bold;

transition:.3s;

box-shadow:0px 5px 15px rgba(0,0,0,.20);

}

.logout:hover{

background:#bb2d3b;

transform:translateY(-3px);

box-shadow:0px 10px 20px rgba(0,0,0,.30);

}

</style>

</head>

<body>

<div class="header">

<div class="left">

<div class="logo">

🚀 Freelancer Marketplace

</div>

<div class="tagline">

Connecting Clients & Freelancers

</div>

</div>

<div class="center">

<div class="title">

Welcome Back 👋

</div>

<div class="subtitle">

Build • Connect • Collaborate • Grow

</div>

</div>

<div class="right">

<div class="user-card">

<div class="welcome-text">

Signed in as

</div>

<div class="username">

<%=username%>

</div>

<div class="role">

<%=role%>

</div>



</div>

<a href="logout.jsp" class="logout" target="_top">

🚪 Logout

</a>

</div>

</div>

<style>

/*=========================
     RESPONSIVE HEADER
=========================*/

@media screen and (max-width:900px){

.header{

flex-direction:column;

text-align:center;

padding:15px;

height:auto;

}

.left,
.center,
.right{

width:100%;

margin:8px 0;

}

.logo{

font-size:28px;

}

.title{

font-size:24px;

}

.username{

font-size:18px;

}

.logout{

display:inline-block;

margin-top:10px;

}

}

@media screen and (max-width:600px){

.logo{

font-size:22px;

}

.title{

font-size:20px;

}

.subtitle{

font-size:13px;

}

.tagline{

font-size:12px;

}

.role{

font-size:12px;

padding:5px 12px;

}

.logout{

padding:10px 18px;

font-size:14px;

}

}

</style>

</body>

</html>