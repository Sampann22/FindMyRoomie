<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, classfile.Mylib" %>
<%@ page import="classfile.RequestHelper" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Matched Listers</title>
    <%@ include file="head.jsp" %>
    <%@ include file="header.jsp" %>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 20px;
        }
        .card-container {
            display: flex;
            overflow-x: auto;
            gap: 20px;
            padding: 20px 0;
        }
        .card {
            flex: 0 0 300px;
            border: 1px solid #ccc;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            padding: 20px;
            background-color: #fff;
        }
        .card h2 {
            margin: 0 0 10px;
            font-size: 20px;
        }
        .card p {
            margin: 5px 0;
        }
        .send-request-btn {
            background-color: #28a745;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-align: center;
            margin-bottom: 5px; /* Add a right margin to create a gap */
            
        }
        .send-request-btn:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
    <h1>Matched Listers</h1>
    <div class="card-container">
        <% 
            Mylib mylib = new Mylib();
            Connection conn = null;
            ResultSet rs = null;

            try {
                // Fetching listers from the database
                String query = "SELECT * FROM lister";  
                rs = mylib.select(query);
                Integer seekerId = (Integer) session.getAttribute("sid"); // Fetch seeker ID from session

                while (rs.next()) {
                    int listerId = rs.getInt("lid"); // Fetch lister ID from the result set
                    String name = rs.getString("lname");
                    String roomType = rs.getString("rtype");
                    String rent = rs.getString("lrent");
                    String gender = rs.getString("lgender");
                    String age = rs.getString("lage");
                    String profession = rs.getString("lprof");
                    String city = rs.getString("lcity");
                    String pincode = rs.getString("lpin");
        %>
        <!-- Card for a lister -->
        <div class="card">
            <h2><%= name %></h2>
            <p><strong>Room Type:</strong> <%= roomType %></p>
            <p><strong>Rent:</strong> ₹<%= rent %></p>
            <p><strong>Gender Preference:</strong> <%= gender %></p>
            <p><strong>Age:</strong> <%= age %></p>
            <p><strong>Profession:</strong> <%= profession %></p>
            <p><strong>City:</strong> <%= city %></p>
            <p><strong>Pincode:</strong> <%= pincode %></p>
            <form method="post">
            
            <%
                // Check if a request already exists
                String checkQuery = "SELECT * FROM request WHERE lister_id='" + listerId + "' AND seeker_id='" + seekerId + "'and status='accepted'";
                if (mylib.exists(checkQuery)) {  
            %>
                <button type="submit" class="send-request-btn btn-danger  " disabled >Approved</button>
                  <button type="submit" class="send-request-btn" name="sentMsg">Send Message</button>


            <%
                } else {// Check if a request already exists
                  checkQuery = "SELECT * FROM request WHERE lister_id='" + listerId + "' AND seeker_id='" + seekerId + "'";
                if (mylib.exists(checkQuery)) {  
            %>
                <button type="submit" class="send-request-btn btn-danger  " disabled >Request Sent</button>
                <input type="hidden" name="listerId" value="<%= listerId %>" />
                <button type="submit" class="send-request-btn" name="btndelete">Delete</button>
            <%
                } else { // Request not sent
            %>
                <input type="hidden" name="listerId" value="<%= listerId %>" />
                <button type="submit" class="send-request-btn" name="btnsent">Send Request</button>
            <%
                }
                }
            %>
            </form>
        </div>
        <% 
                } 

                // Handle form submissions
                if (request.getParameter("btnsent") != null) {
                    // Fetch listerId from form submission
                    int sentListerId = Integer.parseInt(request.getParameter("listerId"));
                    String insertQuery = "INSERT INTO request(seeker_id, lister_id, status) VALUES(" + seekerId + ", " + sentListerId + ", 'pending')";
                    mylib.dml(insertQuery); // Insert request
        %>
                   <script>
                       window.location.href = "match.jsp"; // Redirect after insert
                   </script>
        <%
                }
				if(request.getParameter("sentMsg")!=null){
					%><script>
						window.location.href="chatlist.jsp"
					</script>
					<% 
					}
                if (request.getParameter("btndelete") != null) {
                    // Fetch listerId from form submission
                    int deleteListerId = Integer.parseInt(request.getParameter("listerId"));
                    String deleteQuery = "DELETE FROM request WHERE seeker_id='" + seekerId + "' AND lister_id='" + deleteListerId + "'";
                    mylib.dml(deleteQuery); // Delete request
        %>
                   <script>
                       window.location.href = "match.jsp"; // Redirect after delete
                   </script>
        <%
                }
            } catch (SQLException e) {
                e.printStackTrace();
            } finally {
                try {
                    // Close database connections
                    if (rs != null) rs.close();
                    if (conn != null) conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>
    </div>
    <%@ include file="footer.jsp" %>
</body>
</html>
