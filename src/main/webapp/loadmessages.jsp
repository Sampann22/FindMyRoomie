<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="classfile.MessageLib" %>

<%
	Integer sidInteger = (Integer) session.getAttribute("sid");
	String sid = (sidInteger != null) ? sidInteger.toString() : null;
	
	Integer lidInteger=(Integer)session.getAttribute("lid");
	String lid = (lidInteger != null) ? lidInteger.toString() : null;
	
	try {
	    if (sid != null) {
	    	int senderId = Integer.parseInt(sid);
	        // Proceed with using the sid
	    }else if (lid!=null){
			int senderId = Integer.parseInt(lid);
		}else{
			out.println("<script>alert('Error: User session not found.');</script>");
		}
	}     
	catch (NumberFormatException e) {
	    // Handle invalid number format
	    e.printStackTrace();
	}
    MessageLib messageLib = new MessageLib();
    List<String[]> messages = messageLib.getMessages(userId);

    for(String[] message : messages) {
        out.println("<div class='message-card'>");
        out.println("<span class='message-sender'>" + message[0] + ":</span>");
        out.println("<span class='message-content'>" + message[1] + "</span>");
        out.println("<span class='message-timestamp'>" + message[2] + "</span>");
        out.println("</div>");
    }
%>
<%@ page import="java.sql.*" %>
<%
    int senderId = Integer.parseInt(request.getParameter("sender_id"));
    int receiverId = Integer.parseInt(request.getParameter("receiver_id"));
    Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");
    PreparedStatement pstmt = con.prepareStatement(
        "SELECT * FROM messages WHERE (sender_id=? AND receiver_id=?) OR (sender_id=? AND receiver_id=?) ORDER BY timestamp"
    );
    pstmt.setInt(1, senderId);
    pstmt.setInt(2, receiverId);
    pstmt.setInt(3, receiverId);
    pstmt.setInt(4, senderId);
    ResultSet rs = pstmt.executeQuery();
%>
<div class="chat-messages">
    <% while (rs.next()) { %>
        <div class="message <%= (rs.getInt("sender_id") == senderId) ? "sender" : "receiver" %>">
            <p><%= rs.getString("message_text") %></p>
        </div>
    <% } %>
</div>
<%
    rs.close();
    pstmt.close();
    con.close();
%>
