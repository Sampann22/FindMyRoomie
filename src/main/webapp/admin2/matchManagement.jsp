<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Matches</title>
<%@include file="head.jsp" %>
<%@include file="menu.jsp" %>
</head>
<body>
<!-- Button to navigate to a page for manually adding matches -->
 <h1 style="text-align: center; margin-top: 20px;">Match Management</h1>
<!-- Table to display matches -->
<form method="post" action="updateMatchStatus.jsp">
    <table class="table table-condensed">
        <tr>
            <th>Match ID</th>
            <th>Seeker ID</th>
            <th>Lister ID</th>
            <th>Status</th>
           
        </tr>
        <%
            try (Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");
                 Statement stmt = con.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT * FROM request")) {

                while (rs.next()) {
                    String matchId = rs.getString("request_id");
                    String Seeker = rs.getString("seeker_id");
                    String Lister = rs.getString("lister_id");
                    String status = rs.getString("status");
        %>
        <tr>
            <td><%= matchId %></td>
            <td><%= Seeker %></td>
            <td><%= Lister %></td>
            <td><%= status %></td>
            
        </tr>
        <%
                }
            } catch (SQLException e) {
                e.printStackTrace();
        %>
        <tr>
            <td colspan="5" style="color: red; text-align: center;">Error loading matches. Please try again later.</td>
        </tr>
        <%
            }
        %>
    </table>
</form>
</body>
</html>
