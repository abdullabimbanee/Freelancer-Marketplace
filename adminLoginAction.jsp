<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String username=request.getParameter("username");
String password=request.getParameter("password");

if(username.equals("admin") && password.equals("admin123"))
{

session.setAttribute("admin","admin");
session.setAttribute("adminname","Administrator");

response.sendRedirect("adminhome.jsp");

}
else
{
%>

<!DOCTYPE html>

<html>

<head>

<title>Admin Login Failed</title>

<link rel="stylesheet" href="css/style.css">

<style>

.error{

width:500px;

margin:120px auto;

background:white;

padding:30px;

border-radius:12px;

box-shadow:0px 0px 15px gray;

text-align:center;

}

.error h2{

color:red;

}

</style>

</head>

<body bgcolor="#f5f5f5">

<div class="error">

<h2>

❌ Invalid Admin Credentials

</h2>

<p>

Please enter valid username and password.

</p>

<br>

<a href="adminlogin.jsp">

<input
type="button"
value="Try Again"
class="btn">

</a>

&nbsp;&nbsp;

<a href="index.jsp">

<input
type="button"
value="Home"
class="btn btn-reset">

</a>

</div>

</body>

</html>

<%

}

%>