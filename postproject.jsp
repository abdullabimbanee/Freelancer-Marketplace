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

String name="";
String email="";
String phone="";

try
{

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

PreparedStatement ps=con.prepareStatement(
"select * from users where id=?");

ps.setInt(1,userid);

ResultSet rs=ps.executeQuery();

if(rs.next())
{

name=rs.getString("name");
email=rs.getString("email");
phone=rs.getString("phone");

}

rs.close();
ps.close();
con.close();

}
catch(Exception e)
{
out.println(e);
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Post New Project</title>

<link rel="stylesheet" href="css/style.css">

<style>

.project-container{

width:95%;

margin:auto;

margin-top:20px;

display:flex;

gap:20px;

}

.left-panel{

width:28%;

background:white;

padding:20px;

border-radius:10px;

box-shadow:0px 0px 10px lightgray;

text-align:center;

}

.right-panel{

width:72%;

background:white;

padding:20px;

border-radius:10px;

box-shadow:0px 0px 10px lightgray;

}

.section{

font-size:25px;

font-weight:bold;

color:#0d6efd;

margin-bottom:20px;

}

.info p{

margin:10px;

}

table{

width:100%;

}

td{

padding:10px;

}

</style>

</head>

<body>

<h1 class="title">

POST NEW PROJECT

</h1>

<div class="project-container">

<div class="left-panel">

<img src="images/default.png"

width="180"

height="180"

style="border-radius:50%;border:5px solid #0d6efd;">

<h2><%=name%></h2>

<div class="info">

<p><b>Email :</b> <%=email%></p>

<p><b>Phone :</b> <%=phone%></p>

<hr>

<p>

Fill all project details carefully.

Freelancers will see this project after posting.

</p>

</div>

</div>

<div class="right-panel">

<h2 class="section">

Project Details

</h2>

<form action="postProjectAction.jsp" method="post">

<table>

<tr>

<td width="30%">

Project Title

</td>

<td>

<input

type="text"

name="title"

placeholder="Enter Project Title"

required>

</td>

</tr>

<tr>

<td>

Category

</td>

<td>

<select name="category" required>

<option value="">--Select Category--</option>

<option>Web Development</option>

<option>App Development</option>

<option>UI/UX Design</option>

<option>Graphic Design</option>

<option>Video Editing</option>

<option>Content Writing</option>

<option>Digital Marketing</option>

<option>Data Science</option>

<option>AI / Machine Learning</option>

<option>Other</option>

</select>

</td>

</tr>

<tr>

<td>

Required Skills

</td>

<td>

<textarea

name="skills"

rows="3"

placeholder="Java, JSP, MySQL, React"

required></textarea>

</td>

</tr>

<tr>

<td>

Experience Required

</td>

<td>

<select name="experience">

<option>Fresher</option>

<option>0-1 Year</option>

<option>1-2 Years</option>

<option>2-5 Years</option>

<option>5+ Years</option>

</select>

</td>

</tr>

<tr>

<td>

Budget

</td>

<td>

<input
type="text"
name="budget"
placeholder="Example : ₹20,000"
required>

</td>

</tr>

<tr>

<td>

Deadline

</td>

<td>

<input
type="date"
name="deadline"
required>

</td>

</tr>

<tr>

<td>

Project Type

</td>

<td>

<select name="projecttype" required>

<option value="">--Select Project Type--</option>

<option>Fixed Price</option>

<option>Hourly</option>

</select>

</td>

</tr>

<tr>

<td>

Number of Freelancers Required

</td>

<td>

<input
type="number"
name="freelancersrequired"
min="1"
placeholder="Example : 2"
required>

</td>

</tr>

<tr>

<td>

Work Mode

</td>

<td>

<select name="workmode" required>

<option value="">--Select Work Mode--</option>

<option>Remote</option>

<option>On Site</option>

<option>Hybrid</option>

</select>

</td>

</tr>

<tr>

<td valign="top">

Project Description

</td>

<td>

<textarea
name="description"
rows="6"
placeholder="Describe your project, requirements, expectations, deliverables..."
required></textarea>

</td>

</tr>

<tr>

<td colspan="2" align="center">

<br>

<input
type="submit"
value="Post Project"
class="btn">

&nbsp;&nbsp;&nbsp;

<input
type="reset"
value="Clear"
class="btn btn-reset">

</td>

</tr>

</table>

</form>

</div>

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