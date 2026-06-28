<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

String role=(String)session.getAttribute("role");
Integer userid=(Integer)session.getAttribute("userid");

if(role==null || !role.equals("Client"))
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

"SELECT u.*,f.* FROM users u " +

"INNER JOIN freelancer_profile f " +

"ON u.id=f.user_id " +

"WHERE u.role='Freelancer' " +

"AND (" +

"u.name LIKE ? " +

"OR f.title LIKE ? " +

"OR f.skills LIKE ? " +

"OR f.location LIKE ? " +

") " +

"ORDER BY f.rating DESC,u.name ASC"

);

ps.setString(1,keyword);
ps.setString(2,keyword);
ps.setString(3,keyword);
ps.setString(4,keyword);

rs=ps.executeQuery();

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>

View Freelancers

</title>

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

border-radius:12px;

padding:20px;

margin-bottom:20px;

box-shadow:0px 4px 12px rgba(0,0,0,.15);

display:flex;

align-items:center;

gap:20px;

transition:.3s;

}

.card:hover{

transform:translateY(-4px);

}

.photo{

width:140px;

height:140px;

border-radius:50%;

border:4px solid #0d6efd;

object-fit:cover;

}

.details{

flex:1;

}

.badge{

float:right;

background:#198754;

color:white;

padding:6px 15px;

border-radius:20px;

font-size:13px;

}

.skill{

display:inline-block;

background:#e9ecef;

padding:6px 12px;

margin:4px;

border-radius:20px;

font-size:13px;

}

</style>

</head>

<body>

<div class="container">

<h1 class="heading">

👨‍💻 Available Freelancers

</h1>
<!-- Search Box -->

<div class="searchbox">

<form method="get" action="viewfreelancer.jsp">

<input
type="text"
name="search"
placeholder="Search by Name, Skills, Title or Location..."
value="<%=search%>">

&nbsp;&nbsp;

<input
type="submit"
value="🔍 Search"
class="btn">

&nbsp;&nbsp;

<a href="viewfreelancer.jsp">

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

String image=rs.getString("profile_pic");

if(image==null || image.trim().equals(""))
{
    image="images/default.png";
}

String skills=rs.getString("skills");

if(skills==null)
skills="";

String[] skillArray=skills.split(",");

%>

<div class="card">

<img
src="<%=image%>"
class="photo">

<div class="details">

<span class="badge">

🟢 <%=rs.getString("availability")%>

</span>

<h2 style="color:#0d6efd;">

<%=rs.getString("name")%>

</h2>

<p>

<b>💼 Professional Title :</b>

<%=rs.getString("title")==null?"Not Available":rs.getString("title")%>

</p>

<p>

<b>📍 Location :</b>

<%=rs.getString("location")==null?"Not Available":rs.getString("location")%>

</p>

<p>

<b>💼 Experience :</b>

<%=rs.getString("experience")==null?"Not Available":rs.getString("experience")%>

</p>

<p>

<b>💰 Hourly Rate :</b>

₹ <%=rs.getString("hourly_rate")==null?"0":rs.getString("hourly_rate")%>

</p>

<p>

<b>⭐ Rating :</b>

<%=rs.getDouble("rating")%>/5

</p>

<p>

<b>🛠 Skills :</b>

<br><br>

<%

for(String skill:skillArray)
{

if(!skill.trim().equals(""))
{

%>

<span class="skill">

<%=skill.trim()%>

</span>

<%

}

}

%>

</p>

<div style="margin-top:20px;">

<!-- Action Buttons -->

<a href="viewprofile.jsp?id=<%=rs.getInt("user_id")%>">

<input
type="button"
value="👁 View Profile"
class="btn">

</a>

&nbsp;&nbsp;

<a href="collaborate.jsp?id=<%=rs.getInt("user_id")%>">

<input
type="button"
value="🤝 Collaborate"
class="btn">

</a>

</div>

</div>

</div>

<%

}

if(!found)
{

%>

<div class="card">

<div style="width:100%;text-align:center;padding:30px;">

<h2 style="color:red;">

😔 No Freelancer Found

</h2>

<p style="font-size:18px;">

No freelancer matched your search.

</p>

<br>

<a href="viewfreelancer.jsp">

<input
type="button"
value="View All Freelancers"
class="btn">

</a>

</div>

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

Find the perfect freelancer for your project.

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