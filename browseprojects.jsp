<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

String role=(String)session.getAttribute("role");
Integer userid=(Integer)session.getAttribute("userid");

if(role==null || !role.equals("Freelancer"))
{
    response.sendRedirect("index.jsp");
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
"abdulla");

String keyword="%"+search+"%";

ps=con.prepareStatement(

"SELECT p.*,u.name AS client_name " +

"FROM projects p " +

"INNER JOIN users u ON p.client_id=u.id " +

"WHERE " +

"(p.project_title LIKE ? " +

"OR p.description LIKE ?) " +

"ORDER BY p.project_id DESC"

);

ps.setString(1,keyword);
ps.setString(2,keyword);

rs=ps.executeQuery();

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>

Browse Projects

</title>

<link rel="stylesheet" href="css/style.css">

<style>

body{

margin:0;
padding:0;
background:#f4f7fc;
font-family:Arial;

}

.container{

width:95%;
margin:auto;
padding:20px;

}

.heading{

text-align:center;
color:#0d6efd;
margin-bottom:20px;

}

.searchbox{

background:white;

padding:20px;

border-radius:12px;

box-shadow:0px 4px 12px rgba(0,0,0,.15);

margin-bottom:25px;

text-align:center;

}

.searchbox input[type=text]{

width:420px;

padding:12px;

font-size:16px;

border-radius:8px;

border:1px solid #ccc;

outline:none;

}

.card{

background:white;

padding:25px;

margin-bottom:20px;

border-radius:12px;

box-shadow:0px 4px 12px rgba(0,0,0,.15);

transition:.3s;

}

.card:hover{

transform:translateY(-5px);

}

.title{

font-size:24px;

font-weight:bold;

color:#0d6efd;

}

.badge{

float:right;

background:#198754;

color:white;

padding:6px 15px;

border-radius:20px;

font-size:13px;

}

.info{

margin-top:10px;

font-size:16px;

line-height:28px;

}

</style>

</head>

<body>

<div class="container">

<h1 class="heading">

📂 Browse Projects

</h1>
<!-- Search Box -->

<div class="searchbox">

<form method="get" action="browseprojects.jsp">

<input
type="text"
name="search"
placeholder="Search by Project Title or Description..."
value="<%=search%>">

&nbsp;&nbsp;

<input
type="submit"
value="🔍 Search"
class="btn">

&nbsp;&nbsp;

<a href="browseprojects.jsp">

<input
type="button"
value="Reset"
class="btn">

</a>

</form>

</div>

<%

boolean found=false;

while(rs.next())
{

found=true;

%>

<div class="card">

<span class="badge">

🟢 Open

</span>

<div class="title">

<%=rs.getString("project_title")%>

</div>

<hr>

<div class="info">

<p>

<b>👤 Client :</b>

<%=rs.getString("client_name")%>

</p>

<p>

<b>💰 Budget :</b>

₹ <%=rs.getString("budget")%>

</p>

<p>

<b>📅 Deadline :</b>

<%=rs.getString("deadline")%>

</p>

<p>

<b>📝 Description :</b>

<br><br>

<%=rs.getString("description")%>

</p>

<p>

<b>📍 Project ID :</b>

<%=rs.getInt("project_id")%>

</p>

<br>

<%

PreparedStatement check=con.prepareStatement(

"SELECT application_id,status FROM applications WHERE project_id=? AND freelancer_id=? AND request_type='Apply'"

);

check.setInt(1,rs.getInt("project_id"));
check.setInt(2,userid);

ResultSet checkrs=check.executeQuery();

boolean applied=false;
String applicationStatus="";

if(checkrs.next())
{
    applied=true;
    applicationStatus=checkrs.getString("status");
}

checkrs.close();
check.close();

%>

<div style="margin-top:20px;">

<%

if(applied)
{

String color="orange";

if(applicationStatus.equalsIgnoreCase("Accepted"))
{
    color="green";
}
else if(applicationStatus.equalsIgnoreCase("Rejected"))
{
    color="red";
}

%>
<span style="background:green; color:white; padding:10px 18px; border-radius:25px; font-weight:bold;">

✔ Already Applied
(
<%=applicationStatus%>
)

</span>

&nbsp;&nbsp;

<a href="freelancernotifications.jsp">

<input
type="button"
value="🔔 View Status"
class="btn">

</a>

<%

}
else
{

%>

<a href="applyProject.jsp?id=<%=rs.getInt("project_id")%>">

<input
type="button"
value="🚀 Apply Now"
class="btn">

</a>

<%

}

%>

</div>

</div>

</div>

<%

}

%>
<%

if(!found)
{

%>

<div class="card">

<center>

<h2 style="color:red;">

📂 No Projects Found

</h2>

<p style="font-size:18px;">

No projects matched your search.

</p>

<br>

<a href="browseprojects.jsp">

<input
type="button"
value="View All Projects"
class="btn">

</a>

</center>

</div>

<%

}

rs.close();

ps.close();

con.close();

}
catch(Exception e)
{

%>

<div class="card">

<h2 style="color:red;">

Error

</h2>

<p>

<%=e.getMessage()%>

</p>

</div>

<%

}

%>

<br>

<div style="background:white;
padding:20px;
border-radius:12px;
box-shadow:0px 4px 12px rgba(0,0,0,.15);
text-align:center;">

<h3 style="color:#0d6efd;">

🚀 Freelancer Marketplace

</h3>

<p>

Discover projects that match your skills and grow your freelance career.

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

</div>

</div>

</body>

</html>