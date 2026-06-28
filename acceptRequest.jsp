<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<%
response.setHeader("Cache-Control","no-cache,no-store,must-revalidate");
response.setHeader("Pragma","no-cache");
response.setDateHeader("Expires",0);

String role=(String)session.getAttribute("role");
Integer userid=(Integer)session.getAttribute("userid");

if(role==null || userid==null)
{
    response.sendRedirect("index.jsp");
    return;
}

String id=request.getParameter("id");

if(id==null)
{
    out.println("<center>");
    out.println("<h2 style='color:red;'>Invalid Request</h2>");
    out.println("</center>");
    return;
}

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

boolean allowed=false;
boolean updated=false;

String projectTitle="";
String requestType="";

try
{

Class.forName("com.mysql.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

ps=con.prepareStatement(

"SELECT a.*,p.project_title FROM applications a INNER JOIN projects p ON a.project_id=p.project_id WHERE a.application_id=?"

);

ps.setInt(1,Integer.parseInt(id));

rs=ps.executeQuery();

if(!rs.next())
{

out.println("<center>");
out.println("<h2 style='color:red;'>Application Not Found</h2>");
out.println("</center>");
return;

}

projectTitle=rs.getString("project_title");

requestType=rs.getString("request_type");

String status=rs.getString("status");

int clientid=rs.getInt("client_id");

int freelancerid=rs.getInt("freelancer_id");

if(!status.equals("Pending"))
{

out.println("<center>");
out.println("<h2 style='color:orange;'>This request has already been processed.</h2>");
out.println("</center>");
return;

}

if(requestType.equals("Apply"))
{

if(role.equals("Client") && userid==clientid)
{

allowed=true;

}

}

else if(requestType.equals("Collaborate"))
{

if(role.equals("Freelancer") && userid==freelancerid)
{

allowed=true;

}

}

if(!allowed)
{

out.println("<center>");

out.println("<h2 style='color:red;'>Access Denied</h2>");

out.println("<p>You are not authorized to accept this request.</p>");

out.println("</center>");

return;

}

PreparedStatement update=con.prepareStatement(

"UPDATE applications SET status='Accepted' WHERE application_id=?"

);

update.setInt(1,Integer.parseInt(id));

updated=update.executeUpdate()>0;

update.close();
}
catch(Exception e)
{

out.println("<center>");

out.println("<h2 style='color:red;'>Error : "+e+"</h2>");

out.println("</center>");

}
finally
{

try
{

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

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Request Accepted</title>

<link rel="stylesheet" href="css/style.css">

<style>

.box{

width:650px;

margin:70px auto;

background:white;

padding:30px;

border-radius:10px;

box-shadow:0px 0px 10px lightgray;

text-align:center;

}

.box h2{

color:green;

margin-bottom:15px;

}

.box p{

font-size:18px;

margin-bottom:25px;

}

</style>

</head>

<body>

<div class="box">

<%

if(updated)
{

%>

<h2>✅ Request Accepted Successfully</h2>

<p>

<b><%=projectTitle%></b>

has been accepted successfully.

</p>

<%

if(requestType.equals("Apply"))
{

%>

<p>

The freelancer has now been selected for your project.

</p>

<a href="clientnotifications.jsp">

<input
type="button"
value="Back To Notifications"
class="btn">

</a>

&nbsp;&nbsp;

<a href="clienthome.jsp">

<input
type="button"
value="Dashboard"
class="btn">

</a>

<%

}
else
{

%>

<p>

You accepted the client's collaboration request.

</p>

<a href="freelancernotifications.jsp">

<input
type="button"
value="Back To Notifications"
class="btn">

</a>

&nbsp;&nbsp;

<a href="freelancerhome.jsp">

<input
type="button"
value="Dashboard"
class="btn">

</a>

<%

}

}
else
{

%>

<h2 style="color:red;">

Unable To Accept Request

</h2>

<a href="javascript:history.back()">

<input
type="button"
value="Go Back"
class="btn">

</a>

<%

}

%>

</div>

</body>

</html>