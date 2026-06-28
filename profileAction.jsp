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

/* Form Data */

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

/* Check Profile Already Exists */

ps=con.prepareStatement(
"select * from freelancer_profile where user_id=?");

ps.setInt(1,userid);

rs=ps.executeQuery();

if(rs.next())
{
%>

<html>

<head>

<title>Profile Exists</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="main">

<div class="card">

<center>

<h2 style="color:red;">

Profile Already Exists

</h2>

<p>

You have already created your freelancer profile.

</p>

<br>

<a href="editProfile.jsp">

<input
type="button"
value="Edit Profile"
class="btn">

</a>

&nbsp;&nbsp;

<a href="freelancerhome.jsp">

<input
type="button"
value="Dashboard"
class="btn">

</a>

</center>

</div>

</div>

</body>

</html>

<%

return;

}

/* Continue in Part-2 */
/* Insert New Profile */

ps.close();

String sql="insert into freelancer_profile(user_id,profile_pic,title,skills,experience,education,location,languages,hourly_rate,portfolio,github,linkedin,resume,about,availability) values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

ps=con.prepareStatement(sql);

ps.setInt(1,userid);
ps.setString(2,profilepic);
ps.setString(3,title);
ps.setString(4,skills);
ps.setString(5,experience);
ps.setString(6,education);
ps.setString(7,location);
ps.setString(8,languages);
ps.setString(9,hourlyrate);
ps.setString(10,portfolio);
ps.setString(11,github);
ps.setString(12,linkedin);
ps.setString(13,resume);
ps.setString(14,about);
ps.setString(15,availability);

int x=ps.executeUpdate();

if(x>0)
{
%>

<html>

<head>

<title>Profile Saved</title>

<link rel="stylesheet" href="css/style.css">

<style>

.success-card{

width:600px;

margin:80px auto;

background:white;

padding:30px;

border-radius:10px;

box-shadow:0px 0px 10px gray;

text-align:center;

}

.success-card h1{

color:green;

}

</style>

</head>

<body>

<div class="success-card">

<h1>🎉 Profile Created Successfully</h1>

<p>

Congratulations!

<br><br>

Your Freelancer Profile has been created successfully.

</p>

<br>

<a href="freelancerhome.jsp">

<input
type="button"
value="Go To Dashboard"
class="btn">

</a>

&nbsp;&nbsp;

<a href="editProfile.jsp">

<input
type="button"
value="Edit Profile"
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

<div class="main">

<div class="card">

<center>

<h2 style="color:red;">

Unable To Save Profile

</h2>

<br>

<a href="profile.jsp">

<input
type="button"
value="Try Again"
class="btn">

</a>

</center>

</div>

</div>

</body>

</html>

<%
}

}
catch(Exception e)
{
out.println("<h2 style='color:red;'>Error : "+e+"</h2>");
}
finally
{

try{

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
