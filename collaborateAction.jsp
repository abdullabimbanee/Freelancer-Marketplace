<%@ page import="java.sql.*" %>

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

String freelancerid=request.getParameter("freelancerid");
String projectid=request.getParameter("projectid");
String message=request.getParameter("message");

try
{

Class.forName("com.mysql.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

/* Check Duplicate Request */

PreparedStatement check=con.prepareStatement(

"select * from applications where project_id=? and freelancer_id=? and request_type='Collaborate'"

);

check.setInt(1,Integer.parseInt(projectid));
check.setInt(2,Integer.parseInt(freelancerid));

ResultSet rs=check.executeQuery();

if(rs.next())
{
%>

<html>

<head>

<title>Already Sent</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="card" style="width:600px;margin:80px auto;text-align:center;">

<h2 style="color:red;">

Collaboration Request Already Sent

</h2>

<br>

<input
type="button"
value="Back"
class="btn"
onclick="history.back()">

</div>

</body>

</html>

<%

}
else
{

PreparedStatement ps=con.prepareStatement(

"insert into applications(project_id,freelancer_id,client_id,status,request_type,message) values(?,?,?,?,?,?)"

);

ps.setInt(1,Integer.parseInt(projectid));
ps.setInt(2,Integer.parseInt(freelancerid));
ps.setInt(3,clientid);
ps.setString(4,"Pending");
ps.setString(5,"Collaborate");
ps.setString(6,message);

int x=ps.executeUpdate();

if(x>0)
{
%>

<html>

<head>

<title>Success</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="card" style="width:600px;margin:80px auto;text-align:center;">

<h2 style="color:green;">

🎉 Collaboration Request Sent Successfully

</h2>

<p>

Your collaboration request has been sent to the freelancer.

</p>

<br>

<a href="viewfreelancer.jsp">

<input
type="button"
value="View Freelancers"
class="btn">

</a>

&nbsp;&nbsp;

<a href="clienthome.jsp">

<input
type="button"
value="Dashboard"
class="btn">

</a>

</div>

</body>

</html>

<%
}
else
{

out.println("<h2>Unable To Send Request</h2>");

}

ps.close();

}

rs.close();
check.close();
con.close();

}
catch(Exception e)
{

out.println("<h2 style='color:red;'>Error : "+e+"</h2>");

}
%>