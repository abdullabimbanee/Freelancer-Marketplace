<html>
    <body bgcolor="lightyellow">
        <center>
        <%@ page import="java.sql.*" %>
        <%
        try
        {
            String s1 = request.getParameter("t1");   // role
            String s2 = request.getParameter("t2");   // username
            String s3 = request.getParameter("t3");   // password

            if(s1==null || s2==null || s3==null || s1.equals("") || s2.equals("") || s3.equals(""))
            {
                out.println("<h2>Please enter all login details</h2>");
            }
            else
            {
                Class.forName("com.mysql.jdbc.Driver");

                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/freelancer_marketplace","root","abdulla");

                PreparedStatement ps = con.prepareStatement("select * from users where username=? and password=? and role=?");
                ps.setString(1, s2);
                ps.setString(2, s3);
                ps.setString(3, s1);

                ResultSet rs = ps.executeQuery();

                if(rs.next())
                {
                    session.setAttribute("userid", rs.getInt("id"));
                    session.setAttribute("name", rs.getString("name"));
                    session.setAttribute("username", rs.getString("username"));
                    session.setAttribute("role", rs.getString("role"));

                    if(s1.equals("Client"))
                    {
                        response.sendRedirect("clienthome.jsp");
                    }
                    else if(s1.equals("Freelancer"))
                    {
                        response.sendRedirect("freelancerhome.jsp");
                    }
                }
                else
                {
                    out.println("<h2>Invalid Username / Password / Role</h2>");
                }

                rs.close();
                ps.close();
                con.close();
            }
        }
        catch(Exception e)
        {
            out.println("Error : " + e);
        }
        %>

        <br><br>
        <a href="index.jsp">CLICK HERE</a> <h2>TO GO BACK</h2>
        </center>
    </body>
</html>