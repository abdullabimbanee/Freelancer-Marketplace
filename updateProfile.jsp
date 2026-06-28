<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String role=(String)session.getAttribute("role");

if(role==null || !role.equals("Freelancer"))
{
    response.sendRedirect("index.jsp");
    return;
}

Integer userid=(Integer)session.getAttribute("userid");

if(userid==null)
{
    response.sendRedirect("index.jsp");
    return;
}

/* Receive Form Data */

String title=request.getParameter("title");
String skills=request.getParameter("skills");
String experience=request.getParameter("experience");
String education=request.getParameter("education");
String location=request.getParameter("location");
String languages=request.getParameter("languages");
String hourlyrate=request.getParameter("hourlyrate");
String profilepic=request.getParameter("profilepic");
String portfolio=request.getParameter("portfolio");
String github=request.getParameter("github");
String linkedin=request.getParameter("linkedin");
String resume=request.getParameter("resume");
String about=request.getParameter("about");
String availability=request.getParameter("availability");

try
{

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

PreparedStatement ps=con.prepareStatement(

"update freelancer_profile set profile_pic=?,title=?,skills=?,experience=?,education=?,location=?,languages=?,hourly_rate=?,portfolio=?,github=?,linkedin=?,resume=?,about=?,availability=? where user_id=?"

);

ps.setString(1,profilepic);
ps.setString(2,title);
ps.setString(3,skills);
ps.setString(4,experience);
ps.setString(5,education);
ps.setString(6,location);
ps.setString(7,languages);
ps.setString(8,hourlyrate);
ps.setString(9,portfolio);
ps.setString(10,github);
ps.setString(11,linkedin);
ps.setString(12,resume);
ps.setString(13,about);
ps.setString(14,availability);
ps.setInt(15,userid);

int x=ps.executeUpdate();

if(x>0)
{
%>

<html>

<head>

<title>Profile Updated</title>

<link rel="stylesheet" href="css/style.css">

<style>

.success{

width:600px;

margin:80px auto;

background:white;

padding:30px;

border-radius:10px;

box-shadow:0px 0px 10px gray;

text-align:center;

}

.success h2{

color:green;

}

</style>

</head>

<body>

<div class="success">

<h2>✅ Profile Updated Successfully</h2>

<p>

Your profile has been updated successfully.

</p>

<br>

<a href="welcome.jsp">

<input
type="button"
value="Back To Dashboard"
class="btn">

</a>

&nbsp;&nbsp;

<a href="profile.jsp">

<input
type="button"
value="View Profile"
class="btn">

</a>

</div>

</body>

</html>

<%
}
else
{

out.println("<h2 style='color:red;text-align:center;'>Unable to Update Profile</h2>");

}

ps.close();

con.close();

}
catch(Exception e)
{

out.println("<h2 style='color:red;'>Error : "+e+"</h2>");

}
%>