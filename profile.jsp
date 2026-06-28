<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String role=(String)session.getAttribute("role");

if(role==null || !role.equals("Freelancer"))
{
    response.sendRedirect("index.jsp");
    return;
}

Integer userid=(Integer)session.getAttribute("userid");

if(userid==null)
{
    response.sendRedirect("index.jsp");
    return;
}

String name="";
String username="";
String email="";
String phone="";

/* Profile Variables */

boolean profileExists=false;

String profilepic="";
String title="";
String skills="";
String experience="";
String education="";
String location="";
String languages="";
String hourlyrate="";
String portfolio="";
String github="";
String linkedin="";
String resume="";
String about="";
String availability="Available";

Connection con=null;

PreparedStatement ps=null;

PreparedStatement ps2=null;

ResultSet rs=null;

ResultSet rs2=null;

try
{

Class.forName("com.mysql.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/freelancer_marketplace",
"root",
"abdulla");

/* User Details */

ps=con.prepareStatement(
"select * from users where id=?");

ps.setInt(1,userid);

rs=ps.executeQuery();

if(rs.next())
{

name=rs.getString("name");

username=rs.getString("username");

email=rs.getString("email");

phone=rs.getString("phone");

}

/* Existing Profile */

ps2=con.prepareStatement(
"select * from freelancer_profile where user_id=?");

ps2.setInt(1,userid);

rs2=ps2.executeQuery();

if(rs2.next())
{

profileExists=true;

profilepic=rs2.getString("profile_pic");

title=rs2.getString("title");

skills=rs2.getString("skills");

experience=rs2.getString("experience");

education=rs2.getString("education");

location=rs2.getString("location");

languages=rs2.getString("languages");

hourlyrate=rs2.getString("hourly_rate");

portfolio=rs2.getString("portfolio");

github=rs2.getString("github");

linkedin=rs2.getString("linkedin");

resume=rs2.getString("resume");

about=rs2.getString("about");

availability=rs2.getString("availability");

}

}
catch(Exception e)
{
out.println(e);
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>My Profile</title>

<link rel="stylesheet" href="css/style.css">

<style>

.profile-container{

width:95%;

margin:auto;

margin-top:20px;

display:flex;

gap:20px;

}

.left-panel{

width:28%;

background:white;

padding:20px;

border-radius:10px;

box-shadow:0px 0px 10px lightgray;

text-align:center;

}

.right-panel{

width:72%;

background:white;

padding:20px;

border-radius:10px;

box-shadow:0px 0px 10px lightgray;

}

.profile-image{

width:180px;

height:180px;

border-radius:50%;

border:5px solid #0d6efd;

}

.info{

margin-top:20px;

text-align:left;

}

.info p{

margin:10px;

}

.section{

font-size:25px;

font-weight:bold;

color:#0d6efd;

margin-bottom:20px;

}

</style>

</head>

<body>

<h1 class="title">

MY FREELANCER PROFILE

</h1>

<div class="profile-container">

<div class="left-panel">

<%
if(profilepic==null || profilepic.equals(""))
{
%>

<img src="images/default.png" class="profile-image">

<%
}
else
{
%>

<img src="<%=profilepic%>" class="profile-image">

<%
}
%>

<h2><%=name%></h2>

<div class="info">

<p><b>Username :</b> <%=username%></p>

<p><b>Email :</b> <%=email%></p>

<p><b>Phone :</b> <%=phone%></p>

<hr>

<h3 style="color:blue">

Profile Status

</h3>

<%
if(profileExists)
{
%>

<p style="color:green">

✔ Completed

</p>

<%
}
else
{
%>

<p style="color:red">

Incomplete

</p>

<%
}
%>

</div>

</div>

<div class="right-panel">

<h2 class="section">

Professional Details

</h2>

<form action="<%= profileExists ? "updateProfile.jsp" : "profileAction.jsp" %>" method="post">

<table width="100%">

    <tr>
    <td width="30%">Professional Title</td>
    <td>
        <input type="text"
               name="title"
               value="<%=title%>"
               placeholder="Full Stack Developer"
               required>
    </td>
</tr>

<tr>
    <td>Skills</td>
    <td>
        <textarea
            name="skills"
            rows="3"
            placeholder="Java, JSP, MySQL, React, Python"
            required><%=skills%></textarea>
    </td>
</tr>

<tr>
    <td>Experience</td>
    <td>
        <select name="experience">

            <option value="">--Select Experience--</option>

            <option value="Fresher"
            <%=experience.equals("Fresher")?"selected":""%>>
            Fresher
            </option>

            <option value="0-1 Year"
            <%=experience.equals("0-1 Year")?"selected":""%>>
            0-1 Year
            </option>

            <option value="1-2 Years"
            <%=experience.equals("1-2 Years")?"selected":""%>>
            1-2 Years
            </option>

            <option value="2-5 Years"
            <%=experience.equals("2-5 Years")?"selected":""%>>
            2-5 Years
            </option>

            <option value="5+ Years"
            <%=experience.equals("5+ Years")?"selected":""%>>
            5+ Years
            </option>

        </select>
    </td>
</tr>

<tr>
    <td>Education</td>
    <td>
        <input
        type="text"
        name="education"
        value="<%=education%>"
        placeholder="B.Tech, MCA etc.">
    </td>
</tr>

<tr>
    <td>Location</td>
    <td>
        <input
        type="text"
        name="location"
        value="<%=location%>"
        placeholder="Hyderabad">
    </td>
</tr>

<tr>
    <td>Languages</td>
    <td>
        <input
        type="text"
        name="languages"
        value="<%=languages%>"
        placeholder="English, Hindi, Telugu">
    </td>
</tr>

<tr>
    <td>Hourly Rate</td>
    <td>
        <input
        type="text"
        name="hourlyrate"
        value="<%=hourlyrate%>"
        placeholder="₹500 / Hour">
    </td>
</tr>

<tr>
    <td>Profile Image URL</td>
    <td>
        <input
        type="url"
        name="profilepic"
        value="<%=profilepic%>"
        placeholder="https://example.com/profile.jpg">
    </td>
</tr>

<tr>
    <td>Portfolio URL</td>
    <td>
        <input
        type="url"
        name="portfolio"
        value="<%=portfolio%>"
        placeholder="https://portfolio.com">
    </td>
</tr>

<tr>
    <td>GitHub URL</td>
    <td>
        <input
        type="url"
        name="github"
        value="<%=github%>"
        placeholder="https://github.com/username">
    </td>
</tr>

<tr>
    <td>LinkedIn URL</td>
    <td>
        <input
        type="url"
        name="linkedin"
        value="<%=linkedin%>"
        placeholder="https://linkedin.com/in/username">
    </td>
</tr>

<tr>
    <td>Resume Link</td>
    <td>
        <input
        type="url"
        name="resume"
        value="<%=resume%>"
        placeholder="Google Drive Resume Link">
    </td>
</tr>

<tr>
    <td valign="top">About Yourself</td>
    <td>
        <textarea
            name="about"
            rows="6"
            placeholder="Write about yourself..."><%=about%></textarea>
    </td>
</tr>

<tr>
    <td>Availability</td>
    <td>

        <input
        type="radio"
        name="availability"
        value="Available"
        <%=availability.equals("Available")?"checked":""%>>

        Available

        &nbsp;&nbsp;&nbsp;

        <input
        type="radio"
        name="availability"
        value="Busy"
        <%=availability.equals("Busy")?"checked":""%>>

        Busy

    </td>
</tr>

<tr>

<td colspan="2" align="center">

<br><br>

<%
if(profileExists)
{
%>

<input
type="submit"
value="Update Profile"
class="btn">

<%
}
else
{
%>

<input
type="submit"
value="Save Profile"
class="btn">

<%
}
%>

&nbsp;&nbsp;&nbsp;

<input
type="reset"
value="Clear"
class="btn btn-reset">

</td>

</tr>

</table>

</form>

</div>

</div>

<div class="footer">

<hr>

<p>

© 2026 Freelancer Marketplace

<br>

Designed & Developed By <b>Abdulla Bimbanee</b>

</p>

</div>

</body>

</html>

<%

try
{

if(rs!=null)
rs.close();

if(ps!=null)
ps.close();

if(rs2!=null)
rs2.close();

if(ps2!=null)
ps2.close();

if(con!=null)
con.close();

}
catch(Exception e)
{

}

%>