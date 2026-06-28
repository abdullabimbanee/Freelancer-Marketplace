<%@ page contentType="text/html;charset=UTF-8" %>

<html>

<head>

<title>Freelancer Marketplace - Register</title>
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

<form action="registerAction.jsp" method="post">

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
top:150px;
left:120px;
width:520px;
height:600px;
border-radius:20px;">

<!-- Register Box -->

<div style="
position:absolute;
top:120px;
left:980px;
width:380px;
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

Create Account

</h2>

<label style="font-size:18px;font-weight:bold;color:#0d6efd;">

User Type

</label>

<br>

<select
name="t6"
required
style="
width:100%;
padding:10px;
margin:8px 0 15px;
border-radius:8px;
font-size:16px;">

<option value="">--SELECT--</option>
<option value="Client">Client</option>
<option value="Freelancer">Freelancer</option>

</select>

<label style="font-size:18px;font-weight:bold;color:#0d6efd;">Full Name</label>

<input
type="text"
name="t1"
required
style="width:100%;padding:10px;margin:8px 0 15px;border-radius:8px;font-size:16px;">

<label style="font-size:18px;font-weight:bold;color:#0d6efd;">Username</label>

<input
type="text"
name="t2"
required
style="width:100%;padding:10px;margin:8px 0 15px;border-radius:8px;font-size:16px;">

<label style="font-size:18px;font-weight:bold;color:#0d6efd;">Email</label>

<input
type="email"
name="t3"
required
style="width:100%;padding:10px;margin:8px 0 15px;border-radius:8px;font-size:16px;">

<label style="font-size:18px;font-weight:bold;color:#0d6efd;">Password</label>

<input
type="password"
name="t4"
required
style="width:100%;padding:10px;margin:8px 0 15px;border-radius:8px;font-size:16px;">

<label style="font-size:18px;font-weight:bold;color:#0d6efd;">Confirm Password</label>

<input
type="password"
name="t5"
required
style="width:100%;padding:10px;margin:8px 0 15px;border-radius:8px;font-size:16px;">

<label style="font-size:18px;font-weight:bold;color:#0d6efd;">Phone</label>

<input
type="text"
name="t7"
required
style="width:100%;padding:10px;margin:8px 0 20px;border-radius:8px;font-size:16px;">

<div style="text-align:center;">

<input
type="submit"
value="REGISTER"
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
href="index.jsp"
style="
font-size:20px;
color:#0d6efd;
font-weight:bold;
text-decoration:none;">

Login

</a>

</div>

</div>

</form>

</body>

</html>