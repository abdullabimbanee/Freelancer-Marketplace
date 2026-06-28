<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
String role=(String)session.getAttribute("role");

if(role==null || !role.equals("Freelancer"))
{
    response.sendRedirect("index.jsp");
    return;
}

Integer freelancerid=(Integer)session.getAttribute("userid");

if(freelancerid==null)
{
    response.sendRedirect("index.jsp");
    return;
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Freelancer Notifications</title>

<link rel="stylesheet" href="css/style.css">

<style>

.container{

width:95%;

margin:auto;

}

.card{

background:white;

padding:20px;

margin-top:20px;

border-radius:10px;

box-shadow:0px 0px 10px lightgray;

}

.badge{

float:right;

padding:5px 12px;

border-radius:20px;

color:white;

background:orange;

font-size:13px;

}

.title{

color:#0d6efd;

font-size:28px;

}

.label{

font-weight:bold;

}

</style>

</head>

<body>

<h1 class="title" align="center">

Freelancer Notifications

</h1>

<div class="container">

<%

try
{

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(

"jdbc:mysql://localhost:3306/freelancer_marketplace",

"root",

"abdulla"

);

PreparedStatement ps=con.prepareStatement(

"SELECT a.*,u.name,p.project_title FROM applications a INNER JOIN users u ON a.client_id=u.id INNER JOIN projects p ON a.project_id=p.project_id WHERE a.freelancer_id=? ORDER BY a.applied_date DESC"

);

ps.setInt(1,freelancerid);

ResultSet rs=ps.executeQuery();

while(rs.next())
{

%>

<div class="card">

<span class="badge">

<%=rs.getString("status")%>

</span>

<h2>

<%=rs.getString("project_title")%>

</h2>

<hr>

<p>

<span class="label">

Client :

</span>

<%=rs.getString("name")%>

</p>

<p>

<span class="label">

Request Type :

</span>

<%=rs.getString("request_type")%>

</p>

<p>

<span class="label">

Message :

</span>

<%=rs.getString("message")%>

</p>

<p>

<span class="label">

Requested On :

</span>

<%=rs.getTimestamp("applied_date")%>

</p>

<div style="margin-top:20px;">
<%

String status=rs.getString("status");

if(status.equals("Pending"))
{

%>

<a href="acceptRequest.jsp?id=<%=rs.getInt("application_id")%>">

<input
type="button"
value="Accept"
class="btn">

</a>

&nbsp;&nbsp;

<a href="rejectRequest.jsp?id=<%=rs.getInt("application_id")%>">

<input
type="button"
value="Reject"
class="btn btn-reset">

</a>

<%

}
else if(status.equals("Accepted"))
{

%>

<h3 style="color:green;">

✔ This request has been Accepted.

</h3>

<%

}
else
{

%>

<h3 style="color:red;">

✖ This request has been Rejected.

</h3>

<%

}

%>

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

out.println("<center>");

out.println("<h2 style='color:red;'>Error : "+e+"</h2>");

out.println("</center>");

}

%>

</div>

<div class="footer">

<hr>

<p>

© 2026 Freelancer Marketplace

<br>

Designed & Developed By <b>Abdulla Bimbanee</b>

</p>

</div>

</body>

</html>