<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, classfile.Mylib" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Requests Page</title>
    <%@ include file="head.jsp" %>
    <style>
        .card-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 20px;
            margin: 20px auto;
        }

        .request-card {
            position: relative;
            width: 80%;
            background-color: #f4f4f4;
            border: 1px solid #ddd;
            border-radius: 8px;
            padding: 15px 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            overflow: hidden;
            min-height: 85px;
        }

        .request-card:hover {
            height: auto;
            box-shadow: 0 6px 10px rgba(0, 0, 0, 0.2);
        }

        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-name {
            font-size: 20px;
            font-weight: bold;
        }

        .card-actions {
            display: flex;
            gap: 15px;
        }

        .btn-success {
            background-color: #28a745;
            color: #fff;
            border: none;
            padding: 8px 12px;
            cursor: pointer;
            border-radius: 5px;
        }

        .btn-success:hover {
            background-color: #218838;
        }

        .btn-danger {
            background-color: #dc3545;
            color: #fff;
            border: none;
            padding: 8px 12px;
            cursor: pointer;
            border-radius: 5px;
        }

        .btn-danger:hover {
            background-color: #c82333;
        }

        .btn-disabled {
            background-color: gray;
            color: #fff;
            border: none;
            padding: 8px 12px;
            cursor: not-allowed;
            border-radius: 5px;
        }

        .details {
            display: none;
            font-size: 14px;
            color: #333;
            margin-top: 15px;
        }

        .request-card:hover .details {
            display: block;
        }
    </style>
 
</head>
<body>
<%@ include file="header.jsp" %>

<div class="page-container">
    <h2 class="text-center">Requests</h2>
    <div class="card-container">
        <%
        try{
            Mylib mylib = new Mylib();
            Integer lidInteger = (Integer) session.getAttribute("lid");
            String lid = (lidInteger != null) ? lidInteger.toString() : null;
 			int rid=0;
                    // Retrieve all sid values from requests table for the given lister (lid)
                    String requestQuery = "SELECT seeker_id, status,request.request_id FROM request WHERE lister_id = " + lid;
                    ResultSet requestResultSet = mylib.select(requestQuery);
                   	 	

                    while (requestResultSet.next()) {
                        int sid = requestResultSet.getInt("seeker_id");
                        String currentStatus = requestResultSet.getString("status");
						String accept="accepted";
						String reject="reject";
						 rid=requestResultSet.getInt("request_id");
                        // Retrieve the seeker details from the seeker table based on the sid
                        String seekerQuery = "SELECT * FROM seeker WHERE sid = " + sid;
                        ResultSet seekerResultSet = mylib.select(seekerQuery);

                        while (seekerResultSet.next()) {
                            String seekerName = seekerResultSet.getString("sname");
                            String city = seekerResultSet.getString("scity");
                            String pincode = seekerResultSet.getString("spin");
                            String profession = seekerResultSet.getString("sprof");
                            String gender = seekerResultSet.getString("sgender");
                            String budget = "5000"; // Placeholder budget
        %>
        	
                            <div class="request-card">
                                <div class="card-header">
                                    <span class="card-name"><%= seekerName %></span>
                                    <div class="card-actions" id="btnGroup<%= sid %>">
                                    <form method="post">
                                   
                                        <% if ("accepted".equals(currentStatus) || "rejected".equals(currentStatus)) { %>
                                            <button class="btn-disabled">Request <%= currentStatus %></button>
                                        <% } else { %>
                                            <button class="btn-success" name="btnaccept">Accept</button>
                                            <button class="btn-danger"  name="btnreject">Reject</button>
                                        <% } %>
                                        <tr>
                                        </form>
                                    </div>
                                </div>
                                <div class="details">
                                    <p><strong>City:</strong> <%= city %></p>
                                    <p><strong>Pincode:</strong> <%= pincode %></p>
                                    <p><strong>Profession:</strong> <%= profession %></p>
                                    <p><strong>Gender:</strong> <%= gender %></p>
                                    <p><strong>Budget:</strong> ₹<%= budget %></p>
                                </div>
                            </div>
                            <%
                            
                        }
                        seekerResultSet.close();
                    }
                    requestResultSet.close();
                            %>
                       
     
    </div>
</div>
     <%
     	
     	 
                           if(request.getParameter("btnaccept")!=null){
                        		Mylib obj=new Mylib();
                        		String str="update request set status='accepted' where request_id='"+rid+"'";
                        		obj.dml(str);
                        		
                        		
                        	}
     if(request.getParameter("btnreject")!=null){
 		Mylib obj=new Mylib();
 		String str="delete from request where request_id='"+rid+"'";
 		obj.dml(str);
 		
 		
 	}

                           
               
                } catch (SQLException e) {
                    e.printStackTrace();
                    out.println("<script>alert('Error fetching requests from database.');</script>");
                } finally {
                   
                }
             
                           %>
<%@ include file="footer.jsp" %>
</body>
</html>
