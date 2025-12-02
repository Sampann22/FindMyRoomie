<%@ page import="java.sql.*" %>
<%
    String listerId = request.getParameter("btndelete");

    if (listerId != null) {
        try (Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");
             PreparedStatement ps = con.prepareStatement("DELETE FROM lister WHERE lid = ?")) {
			int i=Integer.parseInt(listerId);
            ps.setInt(1, i);
            ps.executeUpdate();
            response.sendRedirect("listerManagement.jsp"); // Redirect back to the management page
        } catch (SQLException e) {
            e.printStackTrace(); // Log error for debugging
        }
    }
%>
