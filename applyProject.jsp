<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

String role=(String)session.getAttribute("role");

Integer freelancerid=(Integer)session.getAttribute("userid");

if(role==null || !role.equals("Freelancer"))
{
    response.sendRedirect("index.jsp");
    return;
}

String projectid=request.getParameter("id");

if(projectid==null)
{
    response.sendRedirect("browseprojects.jsp");
    return;
}

String projectTitle="";
String clientName="";
String budget="";
String description="";
int clientid=0;

try
{

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

PreparedStatement ps=con.prepareStatement(

"SELECT p.*,u.name FROM projects p INNER JOIN users u ON p.client_id=u.id WHERE p.project_id=?"

);

ps.setInt(1,Integer.parseInt(projectid));

ResultSet rs=ps.executeQuery();

if(rs.next())
{

projectTitle=rs.getString("project_title");

clientName=rs.getString("name");

budget=rs.getString("budget");

description=rs.getString("description");

clientid=rs.getInt("client_id");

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

width:750px;

margin:30px auto;

background:white;

padding:25px;

border-radius:10px;

box-shadow:0px 0px 10px lightgray;

}

table{

width:100%;

}

td{

padding:12px;

}

textarea,input{

width:100%;

padding:10px;

}

</style>

</head>

<body>

<div class="box">

<h2 align="center">

Apply For Project

</h2>

<form action="applyProjectAction.jsp" method="post">

<input type="hidden" name="projectid" value="<%=projectid%>">

<input type="hidden" name="clientid" value="<%=clientid%>">

<table>

<tr>

<td width="30%">

Project

</td>

<td>

<input
type="text"
value="<%=projectTitle%>"
readonly>

</td>

</tr>

<tr>

<td>

Client

</td>

<td>

<input
type="text"
value="<%=clientName%>"
readonly>

</td>

</tr>

<tr>

<td>

Budget

</td>

<td>

<input
type="text"
value="<%=budget%>"
readonly>

</td>

</tr>

<tr>

<td>

Description

</td>

<td>

<textarea rows="4" readonly><%=description%></textarea>

</td>

</tr>

<tr>

<td>

Cover Letter

</td>

<td>

<textarea
name="message"
rows="6"
placeholder="Write why you are the best freelancer for this project..."
required></textarea>

</td>

</tr>

<tr>

<td>

Expected Budget

</td>

<td>

<input
type="text"
name="expectedbudget"
placeholder="Example : 15000"
required>

</td>

</tr>
<tr>

<td colspan="2" align="center">

<br>

<input
type="submit"
value="Apply Now"
class="btn">

&nbsp;&nbsp;

<input
type="button"
value="Back"
class="btn btn-reset"
onclick="history.back()">

</td>

</tr>

</table>

</form>

</div>

</body>

</html>

<%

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