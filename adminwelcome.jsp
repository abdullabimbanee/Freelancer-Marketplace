<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
String admin=(String)session.getAttribute("admin");

if(admin==null)
{
    response.sendRedirect("adminlogin.jsp");
    return;
}

int totalUsers=0;
int totalFreelancers=0;
int totalClients=0;
int totalProjects=0;
int totalApplications=0;
int totalAccepted=0;
int totalPending=0;
int totalRejected=0;

Connection con=null;

try
{

Class.forName("com.mysql.jdbc.Driver");

con=DriverManager.getConnection(

"jdbc:mysql://localhost:3306/freelancer_marketplace",

"root",

"abdulla"

);

/*=========================
      TOTAL USERS
==========================*/

PreparedStatement ps1=con.prepareStatement(

"SELECT COUNT(*) FROM users"

);

ResultSet rs1=ps1.executeQuery();

if(rs1.next())
{

totalUsers=rs1.getInt(1);

}

rs1.close();
ps1.close();

/*=========================
   TOTAL FREELANCERS
==========================*/

PreparedStatement ps2=con.prepareStatement(

"SELECT COUNT(*) FROM users WHERE role='Freelancer'"

);

ResultSet rs2=ps2.executeQuery();

if(rs2.next())
{

totalFreelancers=rs2.getInt(1);

}

rs2.close();
ps2.close();

/*=========================
      TOTAL CLIENTS
==========================*/

PreparedStatement ps3=con.prepareStatement(

"SELECT COUNT(*) FROM users WHERE role='Client'"

);

ResultSet rs3=ps3.executeQuery();

if(rs3.next())
{

totalClients=rs3.getInt(1);

}

rs3.close();
ps3.close();

/*=========================
      TOTAL PROJECTS
==========================*/

PreparedStatement ps4=con.prepareStatement(

"SELECT COUNT(*) FROM projects"

);

ResultSet rs4=ps4.executeQuery();

if(rs4.next())
{

totalProjects=rs4.getInt(1);

}

rs4.close();
ps4.close();

/*=========================
    TOTAL APPLICATIONS
==========================*/

PreparedStatement ps5=con.prepareStatement(

"SELECT COUNT(*) FROM applications"

);

ResultSet rs5=ps5.executeQuery();

if(rs5.next())
{

totalApplications=rs5.getInt(1);

}

rs5.close();
ps5.close();

/*=========================
       ACCEPTED
==========================*/

PreparedStatement ps6=con.prepareStatement(

"SELECT COUNT(*) FROM applications WHERE status='Accepted'"

);

ResultSet rs6=ps6.executeQuery();

if(rs6.next())
{

totalAccepted=rs6.getInt(1);

}

rs6.close();
ps6.close();

/*=========================
        PENDING
==========================*/

PreparedStatement ps7=con.prepareStatement(

"SELECT COUNT(*) FROM applications WHERE status='Pending'"

);

ResultSet rs7=ps7.executeQuery();

if(rs7.next())
{

totalPending=rs7.getInt(1);

}

rs7.close();
ps7.close();

/*=========================
       REJECTED
==========================*/

PreparedStatement ps8=con.prepareStatement(

"SELECT COUNT(*) FROM applications WHERE status='Rejected'"

);

ResultSet rs8=ps8.executeQuery();

if(rs8.next())
{

totalRejected=rs8.getInt(1);

}

rs8.close();
ps8.close();

}
catch(Exception e)
{

out.println("<h2 style='color:red;text-align:center;'>"+e+"</h2>");

}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>

Admin Dashboard

</title>

<link rel="stylesheet" href="css/style.css">

<style>

body{

margin:0;

background:#f4f7fc;

font-family:Segoe UI,Arial,sans-serif;

}

.container{

width:95%;

margin:auto;

padding:20px;

}

.heading{

text-align:center;

font-size:34px;

color:#0d6efd;

font-weight:bold;

margin-bottom:30px;

}

.dashboard{

display:grid;

grid-template-columns:repeat(4,1fr);

gap:20px;

}

.card{

background:white;

padding:25px;

border-radius:15px;

text-align:center;

box-shadow:0px 8px 20px rgba(0,0,0,.10);

transition:.3s;

}

.card:hover{

transform:translateY(-6px);

box-shadow:0px 15px 30px rgba(0,0,0,.18);

}

.icon{

font-size:42px;

margin-bottom:12px;

}

.number{

font-size:38px;

font-weight:bold;

color:#0d6efd;

margin:10px 0;

}

.label{

font-size:18px;

font-weight:bold;

color:#555;

}

</style>

</head>

<body>

<div class="container">

<h1 class="heading">

👨‍💼 Admin Dashboard

</h1>

<div class="dashboard">

<div class="card">

<div class="icon">👥</div>

<div class="number"><%=totalUsers%></div>

<div class="label">Total Users</div>

</div>

<div class="card">

<div class="icon">👨‍💻</div>

<div class="number"><%=totalFreelancers%></div>

<div class="label">Freelancers</div>

</div>

<div class="card">

<div class="icon">🧑‍💼</div>

<div class="number"><%=totalClients%></div>

<div class="label">Clients</div>

</div>

<div class="card">

<div class="icon">📂</div>

<div class="number"><%=totalProjects%></div>

<div class="label">Projects</div>

</div>

<div class="card">

<div class="icon">📄</div>

<div class="number"><%=totalApplications%></div>

<div class="label">Applications</div>

</div>

<div class="card">

<div class="icon">🟢</div>

<div class="number"><%=totalAccepted%></div>

<div class="label">Accepted</div>

</div>

<div class="card">

<div class="icon">🟡</div>

<div class="number"><%=totalPending%></div>

<div class="label">Pending</div>

</div>

<div class="card">

<div class="icon">🔴</div>

<div class="number"><%=totalRejected%></div>

<div class="label">Rejected</div>

</div>

</div>

<br><br>

<div style="margin-top:35px;">

<div class="card">

<h2 style="color:#0d6efd;">

📊 System Status

</h2>

<hr>

<p style="font-size:18px;line-height:35px;">

✅ Database Connection :
<b style="color:green;">
Connected
</b>

<br>

👨‍💻 Admin Session :
<b style="color:green;">
Active
</b>

<br>

📅 Current Date :
<b>

<%=new java.text.SimpleDateFormat("dd MMM yyyy").format(new java.util.Date())%>

</b>

<br>

🕒 Current Time :
<b>

<%=new java.text.SimpleDateFormat("hh:mm a").format(new java.util.Date())%>

</b>

</p>

</div>

<br>

<div class="card">

<h2 style="color:#0d6efd;">

🚀 Quick Actions

</h2>

<hr>

<br>

<a href="viewusers.jsp">

<input
type="button"
value="👥 Manage Users"
class="btn">

</a>

&nbsp;&nbsp;

<a href="viewprojects.jsp">

<input
type="button"
value="📂 Manage Projects"
class="btn">

</a>

&nbsp;&nbsp;

<a href="about.jsp">

<input
type="button"
value="ℹ️ About us"
class="btn">

</a>

</div>

<br>

<div class="card">

<center>

<h2 style="color:#0d6efd;">

Freelancer Marketplace

</h2>

<p style="font-size:18px;">

Administrator Control Panel

</p>

<hr>

<p>

Designed & Developed By

<b>

Abdulla Bimbanee

</b>

</p>

<p style="color:gray;">

© 2026 All Rights Reserved

</p>

</center>

</div>

</div>

</body>

</html>