<%@ page import="java.sql.*"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
String admin=(String)session.getAttribute("admin");

if(admin==null)
{
    response.sendRedirect("adminlogin.jsp");
    return;
}

String search=request.getParameter("search");

if(search==null)
search="";

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

PreparedStatement ps=con.prepareStatement(

"SELECT p.*,u.name clientname FROM projects p INNER JOIN users u ON p.client_id=u.id WHERE p.project_title LIKE ? ORDER BY p.project_id DESC"

);

ps.setString(1,"%"+search+"%");

ResultSet rs=ps.executeQuery();
%>

<html>

<head>

<title>Manage Projects</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container">

<h1 class="title">

📂 Manage Projects

</h1>

<form method="get">

<center>

<input
type="text"
name="search"
value="<%=search%>"
placeholder="Search Project">

<input
type="submit"
value="Search"
class="btn">

<a href="viewprojects.jsp">

<input
type="button"
value="Reset"
class="btn">

</a>

</center>

</form>

<br>

<table>

<tr>

<th>ID</th>

<th>Project</th>

<th>Client</th>

<th>Budget</th>

<th>Deadline</th>

<th>Action</th>

</tr>

<%

boolean found=false;

while(rs.next())
{

found=true;

%>

<tr>

<td><%=rs.getInt("project_id")%></td>

<td><%=rs.getString("project_title")%></td>

<td><%=rs.getString("clientname")%></td>

<td>₹ <%=rs.getString("budget")%></td>

<td><%=rs.getString("deadline")%></td>

<td>

<a href="deleteProject.jsp?id=<%=rs.getInt("project_id")%>"
onclick="return confirm('Delete this project?');">

<input
type="button"
value="🗑 Delete"
class="btn btn-reset">

</a>

</td>

</tr>

<%

}

if(!found)
{

%>

<tr>

<td colspan="6">

<h3 style="color:red;text-align:center;">

No Projects Found

</h3>

</td>

</tr>

<%

}

%>

</table>

<br>

<center>

<a href="adminwelcome.jsp">

<input
type="button"
value="⬅ Back to Dashboard"
class="btn">

</a>

</center>

</div>

</body>

</html>

<%

rs.close();

ps.close();

con.close();

%>