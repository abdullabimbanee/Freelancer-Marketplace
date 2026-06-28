<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>

<html>

<head>

<title>Admin Login</title>



</head>

<body bgcolor="white" style="margin:0;font-family:Arial,sans-serif;">

<form action="adminLoginAction.jsp" method="post">
<style>

/* ==========================
   Mobile Responsive
========================== */

@media screen and (max-width:768px){

img{

display:none;

}

h1{

font-size:32px !important;

}

div[style*="position:absolute"]{

position:relative !important;

top:20px !important;

left:0 !important;

width:90% !important;

margin:20px auto !important;

height:auto !important;

}

input[type=text],
input[type=password],
select{

font-size:16px !important;

}

input[type=submit],
input[type=button]{

width:100%;

margin-top:10px;

}

a{

display:block;

margin-top:15px;

text-align:center;

}

body{

overflow-x:hidden;

}

}

/* Tablet */

@media screen and (min-width:769px) and (max-width:1024px){

img{

width:350px !important;

height:auto !important;

left:40px !important;

top:180px !important;

}

div[style*="position:absolute"]{

left:460px !important;

width:320px !important;

}

}

</style>
<center>

            <div style="
width:100%;
background:#0d6efd;
padding:5px 0;
text-align:center;
box-shadow:0px 3px 10px rgba(0,0,0,.2);
">

<h1 style="
margin:0;
color:white;
font-size:55px;
text-shadow:2px 2px 4px rgba(0,0,0,.4);
">
🚀 FREELANCER MARKETPLACE

</h1>

<h2 style="color:red;">

ADMIN PORTAL

</h2>
            </div>

<!-- Left Image -->

<img src="freelance.png"
alt="Admin"
style="
position:absolute;
top:170px;
left:120px;
width:520px;
height:600px;
border-radius:20px;">

<!-- Login Box -->

<div style="
position:absolute;
top:220px;
left:980px;
width:360px;
background:white;
padding:30px;
border-radius:18px;
box-shadow:0 8px 25px rgba(0,0,0,.25);
text-align:left;">

<h2 style="
text-align:center;
color:blue;
margin-top:0;
margin-bottom:25px;">

🔐 Admin Login

</h2>

<label style="
font-size:22px;
font-weight:bold;
color:blue;">

Username

</label>

<br>

<input
type="text"
name="username"
placeholder="Enter Admin Username"
style="
width:100%;
padding:10px;
margin-top:8px;
margin-bottom:18px;
border:1px solid #999;
border-radius:8px;
font-size:18px;"
required>

<label style="
font-size:22px;
font-weight:bold;
color:blue;">

Password

</label>

<br>

<input
type="password"
name="password"
placeholder="Enter Password"
style="
width:100%;
padding:10px;
margin-top:8px;
margin-bottom:25px;
border:1px solid #999;
border-radius:8px;
font-size:18px;"
required>

<div style="text-align:center;">

<input
type="submit"
value="LOGIN"
style="
background:blue;
color:white;
border:none;
padding:12px 28px;
font-size:18px;
border-radius:8px;
cursor:pointer;
margin-right:10px;">

<a href="index.jsp">

<input
type="button"
value="HOME"
style="
background:red;
color:white;
border:none;
padding:12px 28px;
font-size:18px;
border-radius:8px;
cursor:pointer;">

</a>

</div>



</div>

</center>

</form>

</body>

</html>