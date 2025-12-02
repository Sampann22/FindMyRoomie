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
      // For example, assuming senderId is 1 (you should get it dynamically from session or login)
    int receiverId = Integer.parseInt(request.getParameter("receiverId"));
    String message = request.getParameter("message");

    MessageLib messageLib = new MessageLib();
    boolean result = messageLib.sendMessage(senderId, receiverId, message);

    if(result) {
        out.println("Message sent successfully");
    } else {
        out.println("Error sending message");
    }
%>
<%@ page import="java.sql.*" %>
<%
    int senderId = Integer.parseInt(request.getParameter("sender_id"));
    int receiverId = Integer.parseInt(request.getParameter("receiver_id"));
    String messageText = request.getParameter("message_text");
    Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/fyredb", "postgres", "postgres");
    PreparedStatement pstmt = con.prepareStatement(
        "INSERT INTO messages (sender_id, receiver_id, message_text) VALUES (?, ?, ?)"
    );
    pstmt.setInt(1, senderId);
    pstmt.setInt(2, receiverId);
    pstmt.setString(3, messageText);
    pstmt.executeUpdate();
    pstmt.close();
    con.close();
%>
<div class="message sender">
    <p><%= messageText %></p>
</div>
