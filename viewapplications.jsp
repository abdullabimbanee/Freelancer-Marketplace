<%@ page import="java.sql.*"%>

<%
String admin=(String)session.getAttribute("admin");

if(admin==null)
{
    response.sendRedirect("adminlogin.jsp");
    return;
}

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

PreparedStatement ps=con.prepareStatement(

"SELECT a.*,u.name freelancer,p.project_title " +

"FROM applications a " +

"INNER JOIN users u ON a.freelancer_id=u.id " +

"INNER JOIN projects p ON a.project_id=p.project_id " +

"ORDER BY a.application_id DESC"

);

ResultSet rs=ps.executeQuery();
%>

<html>

<head>

<title>Applications</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="container">

<h1 class="title">

📄 Project Applications

</h1>

<table>

<tr>

<th>ID</th>

<th>Freelancer</th>

<th>Project</th>

<th>Status</th>

<th>Applied On</th>

<th>Action</th>

</tr>

<%

boolean found=false;

while(rs.next())
{

found=true;

%>

<tr>

<td><%=rs.getInt("application_id")%></td>

<td><%=rs.getString("freelancer")%></td>

<td><%=rs.getString("project_title")%></td>

<td>

<%=rs.getString("status")%>

</td>

<td>

<%=rs.getString("application_date")%>

</td>

<td>

<a href="deleteApplication.jsp?id=<%=rs.getInt("application_id")%>"
onclick="return confirm('Delete this application?');">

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

No Applications Found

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