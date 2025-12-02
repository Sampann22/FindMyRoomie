<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin - Lister Management</title>
<%@include file="head.jsp" %>
<%@include file="menu.jsp" %>
</head>
<body> 
 <h1 style="text-align: center; margin-top: 20px;">Lister Management</h1>
 	
<form method="post" action="deleteLister.jsp">
<table class="table table-condensed">
<tr>
    <th>Lister ID</th>
    <th>Lister Name</th>
    <th>Email</th>
    <th>city</th>
    <th>Actions</th>
</tr>
<% 
    try (Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");
         Statement stmt = con.createStatement();
         ResultSet rs = stmt.executeQuery("SELECT lid, lname, lemail, lcity FROM lister")) {

        while (rs.next()) {
            String listerId = rs.getString("lid");
            String name = rs.getString("lname");
            String email = rs.getString("lemail");
            String city = rs.getString("lcity");
            
%>
<tr>
    <td><%= listerId %></td>
    <td><%= name %></td>
    
    <td><%= email %></td>
    <td><%= city %></td>
    <td>
        <button class="btn-danger" type="submit" name="btndelete" value="<%= listerId %>">Delete</button>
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
