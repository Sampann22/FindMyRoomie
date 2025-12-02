<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Seeker Management</title>
    <%@include file="head.jsp" %>
    <%@include file="menu.jsp" %>
</head>
<body>

    <h1 style="text-align: center; margin-top: 20px;">Seeker Management</h1>
    
    <form method="post" action="deleteSeeker.jsp">
        <table class="table table-condensed">
            <caption><h2>Seeker Information</h2></caption>
            <tr>
                <th>Name</th>
                <th>Email</th>
                <th>Profession</th>
                <th>Gender</th>
                <th>Action</th>
            </tr>
            <% 
                try (Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");
                     Statement stmt = con.createStatement();
                     ResultSet rs = stmt.executeQuery("SELECT * FROM seeker")) {
                     
                    while(rs.next()) {
                        String id = rs.getString("sid");
                        String userName = rs.getString("sname");
                        String email = rs.getString("semail");
                        String gender = rs.getString("sgender");
                        String profession = rs.getString("sprof");
            %>
            <tr>
                <td><%= userName %></td>
                <td><%= email %></td>
                <td><%= profession %></td>
                <td><%= gender %></td>
                 
                <td>
                    <button class="btn-danger" type="submit" name="btndelete" value="<%= id %>">Delete</button>
                </td>
            </tr>
            <%
                    }
                } catch (SQLException e) {
                    e.printStackTrace(); // Log error for debugging
                }
            %> 
        </table>
    </form>

</body>
</html>
