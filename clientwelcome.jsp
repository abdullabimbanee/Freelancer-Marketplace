<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

String name=(String)session.getAttribute("name");
String role=(String)session.getAttribute("role");
Integer userid=(Integer)session.getAttribute("userid");

if(role==null || !role.equals("Client"))
{
    response.sendRedirect("index.jsp");
    return;
}

int totalProjects=0;
int totalApplications=0;
int acceptedProjects=0;
int pendingRequests=0;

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

/* Total Projects */

ps=con.prepareStatement(
"SELECT COUNT(*) FROM projects WHERE client_id=?");

ps.setInt(1,userid);

rs=ps.executeQuery();

if(rs.next())
{
    totalProjects=rs.getInt(1);
}

rs.close();
ps.close();

/* Total Applications */

ps=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE client_id=?");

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
"SELECT COUNT(*) FROM applications WHERE client_id=? AND status='Accepted'");

ps.setInt(1,userid);

rs=ps.executeQuery();

if(rs.next())
{
    acceptedProjects=rs.getInt(1);
}

rs.close();
ps.close();

/* Pending */

ps=con.prepareStatement(
"SELECT COUNT(*) FROM applications WHERE client_id=? AND status='Pending'");

ps.setInt(1,userid);

rs=ps.executeQuery();

if(rs.next())
{
    pendingRequests=rs.getInt(1);
}

rs.close();
ps.close();

/* Recent Activity */

ps=con.prepareStatement(

"SELECT u.name,p.project_title,a.status,a.request_type FROM applications a INNER JOIN users u ON a.freelancer_id=u.id INNER JOIN projects p ON a.project_id=p.project_id WHERE a.client_id=? ORDER BY a.applied_date DESC LIMIT 5"

);

ps.setInt(1,userid);

rs=ps.executeQuery();

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Client Dashboard</title>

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

background:linear-gradient(135deg,#198754,#20c997);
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
color:#198754;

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

Manage your projects, review freelancer applications and hire the best talent.

</p>

</div>

<!-- Statistics Cards -->

<div class="cards">

<div class="card">

<h2>

<%=totalProjects%>

</h2>

<p>

📂 Projects Posted

</p>

</div>

<div class="card">

<h2 style="color:#0d6efd;">

<%=totalApplications%>

</h2>

<p>

📨 Applications

</p>

</div>

<div class="card">

<h2 style="color:green;">

<%=acceptedProjects%>

</h2>

<p>

🤝 Accepted

</p>

</div>

<div class="card">

<h2 style="color:orange;">

<%=pendingRequests%>

</h2>

<p>

🔔 Pending

</p>

</div>

</div>

<br><br>

<!-- Quick Actions -->

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0 4px 12px rgba(0,0,0,.15);">

<h2 style="color:#198754;">

⚡ Quick Actions

</h2>

<hr>

<br>

<a href="postproject.jsp" target="f3">

<input
type="button"
value="➕ Post Project"
class="btn">

</a>

&nbsp;&nbsp;

<a href="viewfreelancer.jsp" target="f3">

<input
type="button"
value="👨‍💻 View Freelancers"
class="btn">

</a>

&nbsp;&nbsp;

<a href="clientnotifications.jsp" target="f3">

<input
type="button"
value="🔔 Notifications"
class="btn">

</a>

&nbsp;&nbsp;

<a href="aboutus.jsp" target="f3">

<input
type="button"
value="ℹ About us"
class="btn">

</a>

</div>

<br>
<!-- Recent Applications -->

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0px 4px 12px rgba(0,0,0,.15);">

<h2 style="color:#198754;">

📨 Recent Applications

</h2>

<hr>

<table width="100%" cellpadding="10">

<tr style="background:#198754;color:white;">

<th align="left">

Freelancer

</th>

<th align="left">

Project

</th>

<th align="center">

Request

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

<%=rs.getString("name")%>

</td>

<td>

<%=rs.getString("project_title")%>

</td>

<td align="center">

<%=rs.getString("request_type")%>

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

<td colspan="4" align="center">

No applications received yet.

</td>

</tr>

<%

}

%>

</table>

</div>

<br>

<!-- Hiring Progress -->

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0px 4px 12px rgba(0,0,0,.15);">

<h2 style="color:#198754;">

📈 Hiring Progress

</h2>

<hr>

<p>

Projects with accepted freelancers.

</p>

<%

int progress=0;

if(totalProjects>0)
{

progress=(acceptedProjects*100)/totalProjects;

}

%>

<progress value="<%=progress%>" max="100"
style="width:100%;height:25px;"></progress>

<h3 align="center">

<%=progress%>% Completed

</h3>

</div>

<br>

<!-- Client Tips -->

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0px 4px 12px rgba(0,0,0,.15);">

<h2 style="color:#198754;">

💡 Client Tips

</h2>

<hr>

<ul style="font-size:17px;line-height:35px;">

<li>✔ Post complete project descriptions.</li>

<li>✔ Review freelancer profiles carefully.</li>

<li>✔ Compare proposals before accepting.</li>

<li>✔ Respond quickly to applications.</li>

<li>✔ Track pending collaboration requests.</li>

<li>✔ Keep your projects updated.</li>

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
box-shadow:0px 4px 12px rgba(0,0,0,.15);
text-align:center;">

<h3 style="color:#198754;">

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