<%@ page contentType="text/html;charset=UTF-8" %>

<html>

<head>

<title>Freelancer Marketplace</title>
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

</head>

<body bgcolor="white" style="margin:0;font-family:Arial,sans-serif;">

<form action="verify.jsp" method="post">

<!-- Header -->

<div style="
width:100%;
background:#0d6efd;
padding:20px 0;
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

</div>

<!-- Left Image -->

<img
src="freelance.png"
alt="Freelancer"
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
top:210px;
left:980px;
width:360px;
background:white;
padding:30px;
border-radius:18px;
box-shadow:0px 8px 25px rgba(0,0,0,.25);
text-align:left;
">

<h2 style="
text-align:center;
color:#0d6efd;
margin-top:0;
margin-bottom:25px;
">

Login

</h2>

<label style="font-size:22px;font-weight:bold;color:#0d6efd;">

User Type

</label>

<br>

<select
name="t1"
style="
width:100%;
padding:10px;
margin-top:8px;
margin-bottom:18px;
border:1px solid #999;
border-radius:8px;
font-size:18px;"
required>

<option value="">--SELECT--</option>

<option value="Client">Client</option>

<option value="Freelancer">Freelancer</option>

</select>

<label style="font-size:22px;font-weight:bold;color:#0d6efd;">

User Name

</label>

<br>

<input
type="text"
name="t2"
required
style="
width:100%;
padding:10px;
margin-top:8px;
margin-bottom:18px;
border:1px solid #999;
border-radius:8px;
font-size:18px;">

<label style="font-size:22px;font-weight:bold;color:#0d6efd;">

Password

</label>

<br>

<input
type="password"
name="t3"
required
style="
width:100%;
padding:10px;
margin-top:8px;
margin-bottom:25px;
border:1px solid #999;
border-radius:8px;
font-size:18px;">

<div style="text-align:center;">

<input
type="submit"
value="LOGIN"
style="
background:#0d6efd;
color:white;
border:none;
padding:12px 28px;
font-size:18px;
border-radius:8px;
cursor:pointer;">

&nbsp;&nbsp;

<a
href="register.jsp"
style="
font-size:20px;
color:#0d6efd;
font-weight:bold;
text-decoration:none;">

Register

</a>

</div>

<hr style="margin:25px 0;">

<div style="text-align:center;">

<a href="adminlogin.jsp">

<input
type="button"
value="👨‍💼 Admin Login"
style="
background:#dc3545;
color:white;
border:none;
padding:12px 30px;
font-size:18px;
border-radius:8px;
cursor:pointer;">

</a>

</div>

</div>

</form>

</body>

</html>