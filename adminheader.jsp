<%@ page session="true" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
String adminname=(String)session.getAttribute("adminname");

if(adminname==null)
{
    adminname="Administrator";
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Admin Header</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,sans-serif;
}

body{
margin:0;
}

.header{

height:100%;

background:#0d6efd;

color:white;

display:flex;

justify-content:space-between;

align-items:center;

padding:18px 30px;

}

.logo{

font-size:30px;

font-weight:bold;

}

.admin{

font-size:22px;

font-weight:bold;

}

.right{

display:flex;

align-items:center;

gap:15px;

}

.welcome{

font-size:18px;

font-weight:bold;

}

.logout{

background:red;

color:white;

padding:10px 20px;

text-decoration:none;

border-radius:6px;

font-weight:bold;

}

.logout:hover{

background:darkred;

}

@media(max-width:768px){

.header{

flex-direction:column;

padding:15px;

text-align:center;

height:auto;

gap:10px;

}

.logo{

font-size:24px;

}

.admin{

font-size:20px;

}

.welcome{

font-size:16px;

}

}

</style>

</head>

<body>

<div class="header">

<div class="logo">

🚀 Freelancer Marketplace

</div>

<div class="admin">

👨‍💼 ADMIN PANEL

</div>

<div class="right">

<div class="welcome">

Welcome, <%=adminname%>

</div>

<a href="logout.jsp" class="logout" target="_top">

🚪 Logout

</a>

</div>

</div>

</body>

</html>