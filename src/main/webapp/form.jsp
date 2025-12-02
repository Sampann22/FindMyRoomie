<%@ page import="java.sql.*" %>
<%@ page import="classfile.Mylib" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration Form</title>
    <%@include file="head.jsp" %>
    <link href="css/form.css" rel="stylesheet">
</head>
<body>
    <%@include file="header.jsp" %>

    <%
    // Fetching user ID from session
    int uid = (int) session.getAttribute("uid");
	//String pid=request.getParameter("pid");
    try (Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/dbtemplate", "postgres", "postgres")) {
        // Using PreparedStatement to avoid SQL injection
        
        String query = "SELECT * FROM tbuser WHERE uid = ?";
        try (PreparedStatement pstmt = con.prepareStatement(query)) {
            // Setting the user ID parameter
            pstmt.setInt(1, uid);
            
            // Executing the query
            try (ResultSet rs = pstmt.executeQuery()) {
                // Processing query results
                while(rs.next()) {
                    // Retrieving user details from the result set
                    String userName = rs.getString("uname");
                    String userEmail = rs.getString("uemail");
                    String userNumber = rs.getString("unumber");
    %>   

    <!-- User Registration Form -->
    <div class="row">
        <div class="col-md-3"></div>
        <div class="col-md-6">
            <div class="container-fluid py-5" style="margin: 90px 0;">
                <div class="col-lg-8">
                    <form action=form.jsp method="post">

                        <!-- Displaying user information -->
                        <label for="name">Name</label>
                        <input type="text" id="name" name="name" value="<%=userName%>" readonly>

                        <label for="email">Email:</label>
                        <input type="email" id="email" name="email" value="<%=userEmail %>" readonly>

                        <label for="phone">Phone Number:</label>
                        <input type="tel" id="phone" name="phone" value="<%=userNumber%>" readonly>
						
						<label >Tour Date : </label>
						 <input type="text" name="Date"  placeholder="dd/mm/yy" required> <br><br>
						
                        <!-- File Upload Inputs --> 
                        <label for="aadhar">Upload Aadhar:</label>
                        <input type="file" id="aadhar" name="aadhar" accept=".pdf,.jpg,.jpeg,.png"  >

                        <label for="pan">Upload PAN:</label>
                        <input type="file" id="pan" name="pan" accept=".pdf,.jpg,.jpeg,.png"  >

                        <label for="photo">Upload Photo:</label>
                        <input type="file" id="photo" name="photo" accept=".jpg,.jpeg,.png"  >

                        <!-- Payment Button -->
                        <button type="submit"  name="pay">Payment</button>
                    </form>
                </div>
            </div>
        </div>
        <div class="col-md-3"></div>
    </div>

    <%
                }
            }
        }
    } catch (SQLException e) {
        // Handling SQLException
        e.printStackTrace();
    }
 
   
    %>
 <%
 //<form action="payment.jsp?startDate=<%=request.getParameter("startDate") " method="post">
   if(request.getParameter("pay")!=null)
 {
 	session.setAttribute("date",request.getParameter("Date"));
	//System.out.println(request.getParameter("Date")); 
 	
 	response.sendRedirect("payment.jsp");
	 	 
 }
 %>
    <%@include file="footer.jsp"%>
</body>
</html>
