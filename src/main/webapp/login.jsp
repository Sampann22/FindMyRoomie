<%@ page import="java.sql.*" %>
<%@ page import="classfile.Mylib" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login Page</title>
    <%@include file="head.jsp" %>
</head>
<body>
<%
String adminEmail="admin@gmail.com";
String adminPass="admin";
if (request.getMethod().equalsIgnoreCase("POST")) {
    String pass = request.getParameter("txtpass");
    String email = request.getParameter("txtemail");
    Mylib l1 = new Mylib();
    Connection con = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    try {
        // Step 1: Connect to the database
        Class.forName("org.postgresql.Driver"); // Load PostgreSQL driver
        con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");

        if (con == null) {
            throw new Exception("Failed to establish database connection.");
        }

        // Step 2: Check for Seeker credentials
        String seekerQuery = "SELECT sid, sname FROM seeker WHERE semail = ? AND spass = ?";
        stmt = con.prepareStatement(seekerQuery);
        stmt.setString(1, email);
        stmt.setString(2, pass);
        rs = stmt.executeQuery();

        if (rs.next()) {
        	session.setAttribute("role", 0);
            session.setAttribute("semail", email);
            session.setAttribute("sid", rs.getInt("sid"));
            session.setAttribute("sname", rs.getString("sname"));
%>
            <script>
                alert("Login successful as Seeker");
                window.location.href = "index.jsp";
            </script>
<%
        } else {
            // Step 3: Check for Lister credentials
            String listerQuery = "SELECT lid, lname FROM lister WHERE lemail = ? AND lpass = ?";
            stmt.close(); // Close previous statement
            stmt = con.prepareStatement(listerQuery);
            stmt.setString(1, email);
            stmt.setString(2, pass);
            rs = stmt.executeQuery();

            if (rs.next()) {
            	session.setAttribute("role", 1);
                session.setAttribute("lemail", email);
                session.setAttribute("lid", rs.getInt("lid"));
                session.setAttribute("lname", rs.getString("lname"));
%>
                <script>
                    alert("Login successful as Lister");
                    window.location.href = "index.jsp";
                </script>
<%
            } else if (email.equals(adminEmail) && pass.equals(adminPass)) {
            	
            	//admin login
            	  
%>
            		          <script>
            		              alert("Hello admin, you are logged in!");
            		              window.location.href = "admin2/listerManagement.jsp";
            		          </script>
<%
            		      }else {
%>
                <script>
                    alert("Invalid Credentials");
                </script>
<%
            }
        }
    } catch (Exception e) {
        // Debugging output
        e.printStackTrace();
%>
        <script>
            alert("An error occurred: <%= e.getMessage() %>");
        </script>
<%
    } finally {
        try {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (con != null) con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }
}
%>

<%@include file="header.jsp" %>

<div class="container-fluid bg-registration py-5" style="margin: 90px 0;">
    <div class="container py-5">
        <div class="row align-items-center">
            <div class="col-lg-4"></div>
            <div class="col-lg-5">
                <div class="card border-0">
                    <div class="card-header bg-primary text-center p-4">
                        <h1 class="text-white m-0">Log in</h1>
                    </div>
                    <div class="card-body rounded-bottom bg-white p-5">
                        <form method="POST">
                            <div class="form-group">
                                <input type="email" name="txtemail" class="form-control p-4" placeholder="Your email" required="required" />
                            </div>
                            <div class="form-group">
                                <input type="password" name="txtpass" class="form-control p-4" placeholder="Enter Password" required="required" />
                            </div>
                            <div>
                                <button class="btn btn-primary btn-block py-3" type="submit" name="btnlogin">Login</button>
                            </div>
                            <div align="center" class="p-4">
                                <a href="register.jsp">New User?</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-lg-3"></div>
        </div>
    </div>
</div>

<%@include file="footer.jsp" %>
</body>
</html>
