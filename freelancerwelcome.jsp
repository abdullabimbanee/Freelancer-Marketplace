<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

String name=(String)session.getAttribute("name");
String role=(String)session.getAttribute("role");
Integer userid=(Integer)session.getAttribute("userid");

if(role==null || !role.equals("Freelancer"))
{
    response.sendRedirect("index.jsp");
    return;
}

int totalApplications=0;
int accepted=0;
int pending=0;
int rejected=0;

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try
{

Class.forName("com.mysql.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

/* Total Applications */

ps=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE freelancer_id=?");

ps.setInt(1,userid);

rs=ps.executeQuery();

if(rs.next())
{

totalApplications=rs.getInt(1);

}

rs.close();
ps.close();

/* Accepted */

ps=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE freelancer_id=? AND status='Accepted'");

ps.setInt(1,userid);

rs=ps.executeQuery();

if(rs.next())
{

accepted=rs.getInt(1);

}

rs.close();
ps.close();

/* Pending */

ps=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE freelancer_id=? AND status='Pending'");

ps.setInt(1,userid);

rs=ps.executeQuery();

if(rs.next())
{

pending=rs.getInt(1);

}

rs.close();
ps.close();

/* Rejected */

ps=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE freelancer_id=? AND status='Rejected'");

ps.setInt(1,userid);

rs=ps.executeQuery();

if(rs.next())
{

rejected=rs.getInt(1);

}

rs.close();
ps.close();

/* Recent Activity */

ps=con.prepareStatement(

"SELECT p.project_title,a.status FROM applications a INNER JOIN projects p ON a.project_id=p.project_id WHERE a.freelancer_id=? ORDER BY a.applied_date DESC LIMIT 5"

);

ps.setInt(1,userid);

rs=ps.executeQuery();

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Freelancer Dashboard</title>

<link rel="stylesheet" href="css/style.css">

<style>

body{

margin:0;
padding:0;
font-family:Arial;
background:#f4f7fc;

}

.container{

width:95%;
margin:auto;
padding:20px;

}

.banner{

background:linear-gradient(135deg,#0d6efd,#4f8dfd);
color:white;
padding:30px;
border-radius:12px;
margin-bottom:25px;

}

.banner h1{

margin:0;

}

.banner p{

font-size:18px;

}

.cards{

display:flex;
gap:20px;
flex-wrap:wrap;

}

.card{

flex:1;
min-width:180px;
background:white;
padding:20px;
border-radius:12px;
text-align:center;
box-shadow:0 4px 12px rgba(0,0,0,.15);
transition:.3s;

}

.card:hover{

transform:translateY(-5px);

}

.card h2{

margin:0;
font-size:32px;
color:#0d6efd;

}

.card p{

font-size:18px;
font-weight:bold;

}

</style>

</head>

<body>

<div class="container">

<!-- Welcome Banner -->

<div class="banner">

<h1>

👋 Welcome Back, <%=name%>

</h1>

<p>

Manage your freelance career, track your applications and explore new opportunities.

</p>

</div>

<!-- Statistics Cards -->

<div class="cards">

<div class="card">

<h2>

<%=totalApplications%>

</h2>

<p>

📋 Applications

</p>

</div>

<div class="card">

<h2 style="color:green;">

<%=accepted%>

</h2>

<p>

🟢 Accepted

</p>

</div>

<div class="card">

<h2 style="color:orange;">

<%=pending%>

</h2>

<p>

🟡 Pending

</p>

</div>

<div class="card">

<h2 style="color:red;">

<%=rejected%>

</h2>

<p>

🔴 Rejected

</p>

</div>

</div>

<br><br>

<!-- Quick Actions -->

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0 4px 12px rgba(0,0,0,.15);">

<h2 style="color:#0d6efd;">

⚡ Quick Actions

</h2>

<hr>

<br>

<a href="profile.jsp" target="f3">

<input
type="button"
value="👤 My Profile"
class="btn">

</a>


&nbsp;&nbsp;

<a href="browseprojects.jsp" target="f3">

<input
type="button"
value="📂 Browse Projects"
class="btn">

</a>

&nbsp;&nbsp;

<a href="freelancernotifications.jsp" target="f3">

<input
type="button"
value="🔔 Notifications"
class="btn">

</a>

&nbsp;&nbsp;

<a href="about.jsp" target="f3">

<input
type="button"
value=" ℹ️ ABOUT US"
class="btn">

</a>

</div>

<br>

<!-- Recent Activity -->

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0 4px 12px rgba(0,0,0,.15);">

<h2 style="color:#0d6efd;">

📋 Recent Applications

</h2>

<hr>

<table width="100%" cellpadding="10">

<tr style="background:#0d6efd;color:white;">

<th align="left">

Project

</th>

<th align="center">

Status

</th>

</tr>

<%

boolean records=false;

while(rs.next())
{

records=true;

%>

<tr>

<td>

<%=rs.getString("project_title")%>

</td>

<td align="center">

<%

String s=rs.getString("status");

if(s.equals("Accepted"))
{

%>

<span style="color:green;font-weight:bold;">

🟢 Accepted

</span>

<%

}
else if(s.equals("Pending"))
{

%>

<span style="color:orange;font-weight:bold;">

🟡 Pending

</span>

<%

}
else
{

%>

<span style="color:red;font-weight:bold;">

🔴 Rejected

</span>

<%

}

%>

</td>

</tr>

<%

}

if(!records)
{

%>

<tr>

<td colspan="2" align="center">

No applications yet.

</td>

</tr>

<%

}

%>

</table>

</div>

<br>

<!-- Profile Progress -->

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0 4px 12px rgba(0,0,0,.15);">

<h2 style="color:#0d6efd;">

📈 Profile Completion

</h2>

<hr>

<p>

Complete your profile to attract more clients.

</p>

<progress value="80" max="100" style="width:100%;height:25px;"></progress>

<h3 align="center">

80% Completed

</h3>

</div>

<br>

<!-- Career Tips -->

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0 4px 12px rgba(0,0,0,.15);">

<h2 style="color:#0d6efd;">

💡 Freelancer Tips

</h2>

<hr>

<ul style="font-size:17px;line-height:35px;">

<li>✔ Complete your profile with accurate details.</li>

<li>✔ Upload your latest resume.</li>

<li>✔ Apply to projects regularly.</li>

<li>✔ Keep your skills updated.</li>

<li>✔ Check notifications every day.</li>

<li>✔ Respond quickly to collaboration requests.</li>

</ul>

</div>

<br>

<%

rs.close();
ps.close();
con.close();

}
catch(Exception e)
{

%>

<div style="background:#ffe5e5;
color:red;
padding:20px;
margin:20px;
border-radius:10px;">

<h2>

Error

</h2>

<p>

<%=e.getMessage()%>

</p>

</div>

<%

}

%>

<!-- Footer -->

<br>

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0 4px 12px rgba(0,0,0,.15);
text-align:center;">

<h3 style="color:#0d6efd;">

🚀 Freelancer Marketplace

</h3>

<p>

Designed & Developed By

<b>

Abdulla Bimbanee

</b>

</p>



<hr>

<p style="color:gray;">

© 2026 All Rights Reserved

</p>

</div>

</div>

</body>

</html>