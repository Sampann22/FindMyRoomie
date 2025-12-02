<%@ page import="java.sql.*" %>
<%
    String seekerId = request.getParameter("btndelete");


    if (seekerId != null) {
        try (Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");
             PreparedStatement ps = con.prepareStatement("DELETE FROM seeker WHERE sid = ?")) {
        	int i=Integer.parseInt(seekerId);
            ps.setInt(1, i);
            ps.executeUpdate();
            response.sendRedirect("seekerManagement.jsp"); // Redirect back to the seeker management page
        } catch (SQLException e) {
            e.printStackTrace(); // Log error for debugging
        }
    }
%>
