<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%

Integer userid=(Integer)session.getAttribute("userid");

int notificationCount=0;

try
{

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(

"jdbc:mysql://localhost:3306/freelancer_marketplace",

"root",

"abdulla"

);

PreparedStatement ps=con.prepareStatement(

"SELECT COUNT(*) FROM applications WHERE freelancer_id=? AND status='Pending'"

);

ps.setInt(1,userid);

ResultSet rs=ps.executeQuery();

if(rs.next())
{

notificationCount=rs.getInt(1);

}

rs.close();
ps.close();
con.close();

}
catch(Exception e)
{

notificationCount=0;

}

%>

<html>

<head>

<meta charset="UTF-8">

<title>

Freelancer Menu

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

background:linear-gradient(135deg,#0d6efd,#4f46e5);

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

position:relative;

}

.menu a:hover{

background:#0d6efd;

color:white;

transform:translateX(8px);

}

.badge{

position:absolute;

right:15px;

top:50%;

transform:translateY(-50%);

background:red;

color:white;

padding:3px 9px;

border-radius:50%;

font-size:12px;

font-weight:bold;

min-width:24px;

text-align:center;

box-shadow:0px 3px 8px rgba(255,0,0,.4);

}

.version{

text-align:center;

margin-top:40px;

font-size:13px;

color:#777;

}
.footer-menu{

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

👨‍💻 Freelancer Panel

</div>

<div class="menu">

<a href="freelancerwelcome.jsp" target="f3">

🏠 Home

</a>

<a href="profile.jsp" target="f3">

👤 My Profile

</a>

<a href="browseprojects.jsp" target="f3">

📂 Browse Projects

</a>

<a href="freelancernotifications.jsp" target="f3">

🔔 Notifications

<%

if(notificationCount>0)
{

%>

<span class="badge">

<%=notificationCount%>

</span>

<%

}

%>

</a>

<a href="about.jsp" target="f3">

ℹ️ About Us

</a>

<a href="logout.jsp">

🚪 Logout

</a>
<br>
<br>

</div>

<footer>

<div class="footer-menu">

<hr style="width:90%;">

© 2026 Freelancer Marketplace

<br>

Designed & Developed by

<b>

Abdulla Bimbanee

</b>

</div>


</body>

</html>