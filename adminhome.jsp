<%
String admin=(String)session.getAttribute("admin");

if(admin==null)
{
    response.sendRedirect("adminlogin.jsp");
    return;
}
%>

<!DOCTYPE html>

<html>

<head>

<title>

Admin Home

</title>

</head>

<frameset rows="10%,90%" border="1">

<frame
src="adminheader.jsp"
name="f1"
scrolling="no">

<frameset cols="22%,78%">

<frame
src="adminmenu.jsp"
name="f2">

<frame
src="adminwelcome.jsp"
name="f3">

</frameset>

</frameset>

</html>