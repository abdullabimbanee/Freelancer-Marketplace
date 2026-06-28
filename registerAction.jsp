<html>
<body>

<%@ page import="java.sql.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
try
{
    String s1=request.getParameter("t1"); // Name
    String s2=request.getParameter("t2"); // Username
    String s3=request.getParameter("t3"); // Email
    String s4=request.getParameter("t4"); // Password
    String s5=request.getParameter("t5"); // Confirm Password
    String s6=request.getParameter("t6"); // Role
    String s7=request.getParameter("t7"); // Phone

    Class.forName("com.mysql.jdbc.Driver");

    Connection con=DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/freelancer_marketplace",
    "root",
    "abdulla");

    if(!s4.equals(s5))
    {
%>

<script>
alert("Password and Confirm Password do not match.");
window.location="register.jsp";
</script>

<%
    }
    else
    {
        // Username check
        PreparedStatement ps1=con.prepareStatement("select * from users where username=?");
        ps1.setString(1,s2);

        ResultSet rs1=ps1.executeQuery();

        if(rs1.next())
        {
%>

<script>
alert("This username is already used. Please choose another username.");
window.location="register.jsp";
</script>

<%
        }
        else
        {
            // Email check
            PreparedStatement ps2=con.prepareStatement("select * from users where email=?");
            ps2.setString(1,s3);

            ResultSet rs2=ps2.executeQuery();

            if(rs2.next())
            {
%>

<script>
alert("This email is already registered. Please use another email.");
window.location="register.jsp";
</script>

<%
            }
            else
            {
                PreparedStatement ps=con.prepareStatement("insert into users(name,username,email,password,role,phone) values(?,?,?,?,?,?)");

                ps.setString(1,s1);
                ps.setString(2,s2);
                ps.setString(3,s3);
                ps.setString(4,s4);
                ps.setString(5,s6);
                ps.setString(6,s7);

                int x=ps.executeUpdate();

                if(x>0)
                {
%>

<script>
alert("Registration Successful");
window.location="index.jsp";
</script>

<%
                }

                ps.close();
            }

            rs2.close();
            ps2.close();
        }

        rs1.close();
        ps1.close();
    }

    con.close();
}
catch(Exception e)
{
%>

<script>
alert("Registration Failed.");
window.location="register.jsp";
</script>

<%
}
%>

</body>
</html>