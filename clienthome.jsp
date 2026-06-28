<%
String name = (String)session.getAttribute("name");
String role = (String)session.getAttribute("role");

if(role == null || !role.equals("Client"))
{
    response.sendRedirect("index.jsp");
}
%>

<html>

<head>
<title>Client Home</title>
</head>

<frameset rows="18%,82%" border="1">

<frame src="header.jsp" name="f1" scrolling="no">

<frameset cols="22%,78%">

<frame src="clientmenu.jsp" name="f2">

<frame src="clientwelcome.jsp" name="f3">

</frameset>

</frameset>

</html>