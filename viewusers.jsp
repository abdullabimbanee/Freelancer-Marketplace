<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
String admin=(String)session.getAttribute("admin");

if(admin==null)
{
    response.sendRedirect("adminlogin.jsp");
    return;
}

String search=request.getParameter("search");

if(search==null)
{
    search="";
}

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try
{

Class.forName("com.mysql.jdbc.Driver");

con=DriverManager.getConnection(

"jdbc:mysql://localhost:3306/freelancer_marketplace",

"root",

"abdulla"

);

String keyword="%"+search+"%";

ps=con.prepareStatement(

"SELECT * FROM users " +

"WHERE name LIKE ? " +

"OR username LIKE ? " +

"OR role LIKE ? " +

"ORDER BY id DESC"

);

ps.setString(1,keyword);
ps.setString(2,keyword);
ps.setString(3,keyword);

rs=ps.executeQuery();

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>

Manage Users

</title>

<link rel="stylesheet" href="css/style.css">

<style>

body{

margin:0;

background:#f4f7fc;

font-family:Segoe UI,Arial,sans-serif;

}

.container{

width:96%;

margin:auto;

padding:20px;

}

.heading{

text-align:center;

color:#0d6efd;

font-size:34px;

font-weight:bold;

margin-bottom:25px;

}

.searchbox{

background:white;

padding:20px;

border-radius:15px;

box-shadow:0px 5px 15px rgba(0,0,0,.10);

margin-bottom:25px;

text-align:center;

}
.searchbox input[type=text]{

width:380px;

padding:12px;

font-size:16px;

border:1px solid #ccc;

border-radius:8px;

outline:none;

}

.table-box{

background:white;

padding:20px;

border-radius:15px;

box-shadow:0px 5px 15px rgba(0,0,0,.10);

overflow-x:auto;

}

table{

width:100%;

border-collapse:collapse;

}

th{

background:#0d6efd;

color:white;

padding:15px;

font-size:16px;

}

td{

padding:14px;

border-bottom:1px solid #ddd;

text-align:center;

font-size:15px;

}

tr:nth-child(even){

background:#f8f9fa;

}

tr:hover{

background:#eef5ff;

transition:.3s;

}

.delete{

background:#dc3545;

color:white;

padding:8px 16px;

border-radius:8px;

text-decoration:none;

font-weight:bold;

}

.delete:hover{

background:#bb2d3b;

}

</style>

</head>

<body>

<div class="container">

<h1 class="heading">

👥 Manage Users

</h1>

<div class="searchbox">

<form method="get" action="viewusers.jsp">

<input
type="text"
name="search"
placeholder="Search by Name, Username or Role..."
value="<%=search%>">

&nbsp;&nbsp;

<input
type="submit"
value="🔍 Search"
class="btn">

&nbsp;&nbsp;

<a href="viewusers.jsp">

<input
type="button"
value="Reset"
class="btn">

</a>

</form>

</div>

<div class="table-box">

<table>

<tr>

<th>ID</th>

<th>Name</th>

<th>Username</th>

<th>Role</th>

<th>Email</th>

<th>Phone</th>

<th>Action</th>

</tr>

<%

boolean found=false;

while(rs.next())
{

found=true;

%>

<tr>

<td>

<%=rs.getInt("id")%>

</td>

<td>

<%=rs.getString("name")%>

</td>

<td>

<%=rs.getString("username")%>

</td>

<td>

<%

String role=rs.getString("role");

if(role.equalsIgnoreCase("Freelancer"))
{

%>

<span style="color:green;font-weight:bold;">

👨‍💻 Freelancer

</span>

<%

}
else
{

%>

<span style="color:#0d6efd;font-weight:bold;">

🧑‍💼 Client

</span>

<%

}

%>

</td>

<td>

<%=rs.getString("email")%>

</td>

<td>

<%=rs.getString("phone")%>

</td>

<td>

<a href="adminViewUser.jsp?id=<%=rs.getInt("id")%>">

<input
type="button"
value="👁 View"
class="btn">

</a>

&nbsp;

<a href="deleteUser.jsp?id=<%=rs.getInt("id")%>"
onclick="return confirm('Are you sure you want to delete this user?');">

<input
type="button"
value="🗑 Delete"
class="btn btn-reset">

</a>

</td>

</tr>

<%

}

if(!found)
{

%>

<tr>

<td colspan="7">

<h3 style="color:red;">

No Users Found

</h3>

</td>

</tr>

<%

}

%>

</table>

</div>

<br>

<div class="card">

<center>

<h2 style="color:#0d6efd;">

👨‍💼 Admin Panel

</h2>

<p>

Manage all registered users of the Freelancer Marketplace from one place.

</p>

<hr>

<p>

Designed & Developed By

<b>

Abdulla Bimbanee

</b>

</p>

<p style="color:gray;">

© 2026 Freelancer Marketplace

</p>

</center>

</div>

</div>

</body>

</html>

<%

rs.close();

ps.close();

con.close();

}
catch(Exception e)
{

%>

<div style="width:90%;
margin:auto;
margin-top:30px;
background:white;
padding:25px;
border-radius:12px;
box-shadow:0px 5px 15px rgba(0,0,0,.15);
text-align:center;">

<h2 style="color:red;">

⚠ Error

</h2>

<p>

<%=e.getMessage()%>

</p>

</div>

<%

}

%>