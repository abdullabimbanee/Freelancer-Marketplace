<%
String name = (String)session.getAttribute("name");
String role = (String)session.getAttribute("role");

if(role == null || !role.equals("Freelancer"))
{
    response.sendRedirect("index.jsp");
}
%>

<html>

<head>
<title>Freelancer Home</title>
</head>

<frameset rows="18%,82%" border="1">

<frame src="header.jsp" name="f1" scrolling="no">

<frameset cols="22%,78%">

<frame src="freelancermenu.jsp" name="f2">

<frame src="freelancerwelcome.jsp" name="f3">

</frameset>

</frameset>

</html>