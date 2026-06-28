<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
String role=(String)session.getAttribute("role");

if(role==null || !role.equals("Client"))
{
    response.sendRedirect("index.jsp");
    return;
}

Integer clientid=(Integer)session.getAttribute("userid");

if(clientid==null)
{
    response.sendRedirect("index.jsp");
    return;
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Client Notifications</title>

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

padding:6px 14px;

border-radius:20px;

background:orange;

color:white;

font-size:13px;

}

.label{

font-weight:bold;

}

</style>

</head>

<body>

<h1 class="title" align="center">

Client Notifications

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

"SELECT a.*,u.name,p.project_title FROM applications a INNER JOIN users u ON a.freelancer_id=u.id INNER JOIN projects p ON a.project_id=p.project_id WHERE a.client_id=? ORDER BY a.applied_date DESC"

);

ps.setInt(1,clientid);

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

Freelancer :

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

    if(rs.getString("request_type").equals("Apply"))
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
    else
    {

%>

<h3 style="color:orange;">

⏳ Collaboration Request Sent

<br>

Waiting for Freelancer Response

</h3>

<%

    }

}
else if(status.equals("Accepted"))
{

%>

<h3 style="color:green;">

✔ Request Accepted Successfully

</h3>

<%

}
else
{

%>

<h3 style="color:red;">

❌ Request Rejected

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

<footer>
    <div class="footer">

<hr>

<p>

© 2026 Freelancer Marketplace

<br>

Designed & Developed By <b>Abdulla Bimbanee</b>

</p>

</div>
</footer>

</body>

</html>