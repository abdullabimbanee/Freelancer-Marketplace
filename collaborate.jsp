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

String freelancerid=request.getParameter("id");

String freelancerName="";

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

/* Freelancer Name */

PreparedStatement ps1=con.prepareStatement(
"select name from users where id=?");

ps1.setInt(1,Integer.parseInt(freelancerid));

ResultSet rs1=ps1.executeQuery();

if(rs1.next())
{
    freelancerName=rs1.getString("name");
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Collaborate</title>

<link rel="stylesheet" href="css/style.css">

<style>

.box{

width:700px;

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

</style>

</head>

<body>

<div class="box">

<h2 align="center" style="color:#0d6efd;">

Collaborate With Freelancer

</h2>

<form action="collaborateAction.jsp" method="post">

<input
type="hidden"
name="freelancerid"
value="<%=freelancerid%>">

<table>

<tr>

<td width="30%">

Freelancer

</td>

<td>

<input
type="text"
value="<%=freelancerName%>"
readonly>

</td>

</tr>

<tr>

<td>

Select Project

</td>

<td>

<select name="projectid" required>

<option value="">-- Select Project --</option>

<%

PreparedStatement ps2=con.prepareStatement(

"select project_id,project_title from projects where client_id=? and status='Open'"

);

ps2.setInt(1,clientid);

ResultSet rs2=ps2.executeQuery();

while(rs2.next())
{

%>

<option value="<%=rs2.getInt("project_id")%>">

<%=rs2.getString("project_title")%>

</option>

<%

}

%>

</select>

</td>

</tr>

<tr>

<td>

Message

</td>

<td>

<textarea

name="message"

rows="5"

placeholder="Example : I liked your profile. I would like to work with you on this project."></textarea>

</td>

</tr>
<tr>

<td colspan="2" align="center">

<br>

<input
type="submit"
value="Send Collaboration Request"
class="btn">

&nbsp;&nbsp;&nbsp;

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

rs1.close();
ps1.close();

rs2.close();
ps2.close();

con.close();

%>