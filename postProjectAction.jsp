<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String role=(String)session.getAttribute("role");

if(role==null || !role.equals("Client"))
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
String category=request.getParameter("category");
String skills=request.getParameter("skills");
String experience=request.getParameter("experience");
String budget=request.getParameter("budget");
String deadline=request.getParameter("deadline");
String projecttype=request.getParameter("projecttype");
String freelancersrequired=request.getParameter("freelancersrequired");
String workmode=request.getParameter("workmode");
String description=request.getParameter("description");

try
{

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

PreparedStatement ps=con.prepareStatement(

"insert into projects(client_id,project_title,category,skills_required,experience_required,budget,deadline,project_type,description,freelancers_required,work_mode) values(?,?,?,?,?,?,?,?,?,?,?)"

);

ps.setInt(1,userid);
ps.setString(2,title);
ps.setString(3,category);
ps.setString(4,skills);
ps.setString(5,experience);
ps.setString(6,budget);
ps.setString(7,deadline);
ps.setString(8,projecttype);
ps.setString(9,description);
ps.setInt(10,Integer.parseInt(freelancersrequired));
ps.setString(11,workmode);

int x=ps.executeUpdate();

if(x>0)
{
%>

<html>

<head>
<meta charset="UTF-8">
<title>Project Posted</title>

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

<h2>🎉 Project Posted Successfully</h2>

<p>

Your project is now visible to freelancers.

</p>

<br>

<a href="postproject.jsp">

<input
type="button"
value="Post Another Project"
class="btn">

</a>

&nbsp;&nbsp;

<a href="welcome.jsp">

<input
type="button"
value="Back To Dashboard"
class="btn">

</a>

</div>

</body>

</html>

<%
}
else
{
%>

<html>

<head>

<title>Error</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<center>

<h2 style="color:red;">

Unable To Post Project

</h2>

<br>

<a href="postproject.jsp">

<input
type="button"
value="Try Again"
class="btn">

</a>

</center>

</body>

</html>

<%
}

ps.close();
con.close();

}
catch(Exception e)
{

out.println("<h2 style='color:red;'>Error : "+e+"</h2>");

}
%>