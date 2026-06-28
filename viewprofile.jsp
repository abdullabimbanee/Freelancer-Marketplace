<%@ page import="java.sql.*" %>

<%
String role=(String)session.getAttribute("role");

if(role==null)
{
response.sendRedirect("index.jsp");
return;
}

String id=request.getParameter("id");

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

PreparedStatement ps=con.prepareStatement(

"SELECT u.*,f.* FROM users u INNER JOIN freelancer_profile f ON u.id=f.user_id WHERE u.id=?"

);

ps.setInt(1,Integer.parseInt(id));

ResultSet rs=ps.executeQuery();

String image="images/default.png";

if(rs.next())
{

if(rs.getString("profile_pic")!=null &&
!rs.getString("profile_pic").equals(""))
{

image=rs.getString("profile_pic");

}

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Freelancer Profile</title>

<link rel="stylesheet" href="css/style.css">

<style>

.profile{

width:90%;

margin:auto;

margin-top:20px;

background:white;

padding:30px;

border-radius:10px;

box-shadow:0px 0px 10px lightgray;

}

.top{

display:flex;

gap:30px;

}

.photo{

width:220px;

height:220px;

border-radius:50%;

border:5px solid #0d6efd;

object-fit:cover;

}

.info{

flex:1;

}

.info h1{

color:#0d6efd;

}

table{

width:100%;

margin-top:20px;

}

td{

padding:10px;

}

.label{

font-weight:bold;

color:#333;

width:220px;

}

</style>

</head>

<body>

<div class="profile">

<div class="top">

<img src="<%=image%>" class="photo">

<div class="info">

<h1>

<%=rs.getString("name")%>

</h1>

<h3>

<%=rs.getString("title")%>

</h3>

<p>

<b>Email :</b>

<%=rs.getString("email")%>

</p>

<p>

<b>Phone :</b>

<%=rs.getString("phone")%>

</p>

<p>

<b>Availability :</b>

<%=rs.getString("availability")%>

</p>

</div>

</div>

<hr>

<table>
<tr>

<td class="label">

Professional Title

</td>

<td>

<%=rs.getString("title")%>

</td>

</tr>

<tr>

<td class="label">

Skills

</td>

<td>

<%=rs.getString("skills")%>

</td>

</tr>

<tr>

<td class="label">

Experience

</td>

<td>

<%=rs.getString("experience")%>

</td>

</tr>

<tr>

<td class="label">

Education

</td>

<td>

<%=rs.getString("education")%>

</td>

</tr>

<tr>

<td class="label">

Location

</td>

<td>

<%=rs.getString("location")%>

</td>

</tr>

<tr>

<td class="label">

Languages

</td>

<td>

<%=rs.getString("languages")%>

</td>

</tr>

<tr>

<td class="label">

Hourly Rate

</td>

<td>

<%=rs.getString("hourly_rate")%>

</td>

</tr>

<tr>

<td class="label">

Portfolio

</td>

<td>

<a href="<%=rs.getString("portfolio")%>" target="_blank">

<%=rs.getString("portfolio")%>

</a>

</td>

</tr>

<tr>

<td class="label">

GitHub

</td>

<td>

<a href="<%=rs.getString("github")%>" target="_blank">

<%=rs.getString("github")%>

</a>

</td>

</tr>

<tr>

<td class="label">

LinkedIn

</td>

<td>

<a href="<%=rs.getString("linkedin")%>" target="_blank">

<%=rs.getString("linkedin")%>

</a>

</td>

</tr>

<tr>

<td class="label">

Resume

</td>

<td>

<a href="<%=rs.getString("resume")%>" target="_blank">

View Resume

</a>

</td>

</tr>

<tr>

<td class="label" valign="top">

About Me

</td>

<td>

<%=rs.getString("about")%>

</td>

</tr>

<tr>

<td colspan="2" align="center">

<br>

<a href="collaborate.jsp?id=<%=rs.getInt("user_id")%>">

<input

type="button"

value="Collaborate"

class="btn">

</a>

&nbsp;&nbsp;&nbsp;

<input

type="button"

value="Back"

class="btn btn-reset"

onclick="history.back()">

</td>

</tr>

</table>

</div>

</body>

</html>

<%

}

else

{

out.println("<center>");

out.println("<h2>No Freelancer Profile Found</h2>");

out.println("</center>");

}

rs.close();

ps.close();

con.close();

%>