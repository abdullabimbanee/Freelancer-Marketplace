<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

String role=(String)session.getAttribute("role");
Integer freelancerid=(Integer)session.getAttribute("userid");

if(role==null || freelancerid==null || !role.equals("Freelancer"))
{
    response.sendRedirect("index.jsp");
    return;
}

String projectid=request.getParameter("projectid");
String clientid=request.getParameter("clientid");
String message=request.getParameter("message");
String expectedbudget=request.getParameter("expectedbudget");

if(projectid==null || clientid==null)
{
    response.sendRedirect("browseprojects.jsp");
    return;
}

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

boolean applied=false;
boolean inserted=false;

try
{

Class.forName("com.mysql.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

/* Duplicate Apply Check */

ps=con.prepareStatement(

"SELECT * FROM applications WHERE project_id=? AND freelancer_id=? AND request_type='Apply' AND status IN('Pending','Accepted')"

);

ps.setInt(1,Integer.parseInt(projectid));
ps.setInt(2,freelancerid);

rs=ps.executeQuery();

if(rs.next())
{

applied=true;

}
else
{

PreparedStatement insert=con.prepareStatement(

"INSERT INTO applications(project_id,freelancer_id,client_id,status,request_type,message,expected_budget) VALUES(?,?,?,?,?,?,?)"

);

insert.setInt(1,Integer.parseInt(projectid));
insert.setInt(2,freelancerid);
insert.setInt(3,Integer.parseInt(clientid));
insert.setString(4,"Pending");
insert.setString(5,"Apply");
insert.setString(6,message);
insert.setString(7,expectedbudget);

inserted=insert.executeUpdate()>0;

insert.close();

}
}
catch(Exception e)
{

out.println("<center>");

out.println("<h2 style='color:red;'>Error : "+e+"</h2>");

out.println("</center>");

}
finally
{

try
{

if(rs!=null)
rs.close();

if(ps!=null)
ps.close();

if(con!=null)
con.close();

}
catch(Exception e){}

}

%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Apply Project</title>

<link rel="stylesheet" href="css/style.css">

<style>

.box{

width:650px;

margin:70px auto;

background:white;

padding:30px;

border-radius:10px;

box-shadow:0px 0px 10px lightgray;

text-align:center;

}

.box h2{

margin-bottom:20px;

}

.box p{

font-size:18px;

margin-bottom:25px;

}

</style>

</head>

<body>

<div class="box">

<%

if(applied)
{

%>

<h2 style="color:orange;">

⚠ You Have Already Applied

</h2>

<p>

You have already applied for this project.

Please wait for the client's response.

</p>

<a href="browseprojects.jsp">

<input
type="button"
value="Browse Projects"
class="btn">

</a>

&nbsp;&nbsp;

<a href="freelancernotifications.jsp">

<input
type="button"
value="My Notifications"
class="btn">

</a>

<%

}
else if(inserted)
{

%>

<h2 style="color:green;">

✅ Application Submitted Successfully

</h2>

<p>

Your application has been sent to the client.

Please wait for the client's response.

</p>

<a href="browseprojects.jsp">

<input
type="button"
value="Browse More Projects"
class="btn">

</a>

&nbsp;&nbsp;

<a href="freelancernotifications.jsp">

<input
type="button"
value="My Notifications"
class="btn">

</a>

<%

}
else
{

%>

<h2 style="color:red;">

Unable To Submit Application

</h2>

<p>

Please try again later.

</p>

<a href="javascript:history.back()">

<input
type="button"
value="Go Back"
class="btn">

</a>

<%

}

%>

</div>

</body>

</html>