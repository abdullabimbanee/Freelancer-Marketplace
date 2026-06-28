<%@ page import="java.sql.*"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String admin=(String)session.getAttribute("admin");

if(admin==null)
{
    response.sendRedirect("adminlogin.jsp");
    return;
}

int id=Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

PreparedStatement ps=con.prepareStatement(
"select * from users where id=?");

ps.setInt(1,id);

ResultSet rs=ps.executeQuery();

if(rs.next())
{
%>

<html>

<head>

<title>User Details</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="card" style="width:700px;margin:30px auto;">

<h2 align="center">👤 User Details</h2>

<hr>

<table>

<tr>
<td><b>Name</b></td>
<td><%=rs.getString("name")%></td>
</tr>

<tr>
<td><b>Username</b></td>
<td><%=rs.getString("username")%></td>
</tr>

<tr>
<td><b>Role</b></td>
<td><%=rs.getString("role")%></td>
</tr>

<tr>
<td><b>Email</b></td>
<td><%=rs.getString("email")%></td>
</tr>

<tr>
<td><b>Phone</b></td>
<td><%=rs.getString("phone")%></td>
</tr>

<%

if(rs.getString("role").equals("Freelancer"))
{

PreparedStatement ps2=con.prepareStatement(

"select * from freelancer_profile where user_id=?"

);

ps2.setInt(1,id);

ResultSet rs2=ps2.executeQuery();

if(rs2.next())
{

%>

<tr>

<td><b>Title</b></td>

<td><%=rs2.getString("title")%></td>

</tr>

<tr>

<td><b>Skills</b></td>

<td><%=rs2.getString("skills")%></td>

</tr>

<tr>

<td><b>Experience</b></td>

<td><%=rs2.getString("experience")%></td>

</tr>

<tr>

<td><b>Location</b></td>

<td><%=rs2.getString("location")%></td>

</tr>

<tr>

<td><b>Availability</b></td>

<td><%=rs2.getString("availability")%></td>

</tr>

<%

}

rs2.close();
ps2.close();

}

%>

</table>

<br>

<center>

<a href="viewusers.jsp">

<input
type="button"
value="⬅ Back"
class="btn">

</a>

</center>

</div>

</body>

</html>

<%

}

rs.close();

ps.close();

con.close();

%>