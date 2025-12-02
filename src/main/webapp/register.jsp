<%@page import="classfile.Mylib"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up</title>
<%@include file="head.jsp" %>
</head>
<body>
<%@include file="header.jsp" %>

<%
if (request.getParameter("btnsave") != null) {
    String name = request.getParameter("txtname").trim();
    String pass = request.getParameter("txtpass").trim();
    String email = request.getParameter("txtemail").trim();
    String role = request.getParameter("userRole");
    int roleValue = role.equals("Seeker") ? 1 : 0;
 
    if (name.isEmpty() || pass.isEmpty() || email.isEmpty() || role == null) {
%>
        <script>
            alert("All fields are required. Please fill out the form completely.");
            window.location.href = "register.jsp";
        </script>
<%
    } else {
    	if(roleValue==0){
    		 String str = "select * from lister where lemail='" + email + "'";
    	        Mylib l1 = new Mylib();
    	        if (l1.exists(str)) {
    	%>			
    	            <script>
    	                alert("Already Registered. Please Log in.");
    	                window.location.href = "login.jsp";
    	            </script>
    	<%
    	        } else {
    	            String insertQuery = "insert into lister(lname, lpass, lemail) values('" + name + "', '" + pass + "', '" + email + "')";
    	            l1.dml(insertQuery);
    	%>
    	            <script>
    	                alert("Registration Successful!");
    	                window.location.href = "login.jsp";
    	            </script>
    	<%
    	        }
    	}else{
    		 String str = "select * from seeker where semail='" + email + "'";
 	        Mylib l1 = new Mylib();
 	        if (l1.exists(str)) {
 	%>			
 	            <script>
 	                alert("Already Registered. Please Log in.");
 	                window.location.href = "login.jsp";
 	            </script>
 	<%
 	        } else {
 	            String insertQuery = "insert into seeker(sname, spass, semail) values('" + name + "', '" + pass + "', '" + email + "')";
 	            l1.dml(insertQuery);
 	%>
 	            <script>
 	                alert("Registration Successful!");
 	                window.location.href = "login.jsp";
 	            </script>
 	<%
 	        }
    		
    	}
   
       
    }
}
%>

<!-- Registration Start -->
<div class="container-fluid bg-registration py-5" style="margin: 90px 0;">
    <div class="container py-5">
        <div class="row align-items-center">
            <div class="col-lg-7 mb-5 mb-lg-0">
                <div class="mb-4">
                    <h6 class="text-primary text-uppercase" style="letter-spacing: 5px;">Find Your Match</h6>
                    <h1 class="text-white"><span class="text-primary">Sign Up Now</span> And Start Searching</h1>
                </div>
                <p class="text-white">
                    Join our community and find your perfect roommate or room. Save time and money by using our platform to connect with compatible matches based on your preferences. 
                </p>
                <ul class="list-inline text-white m-0">
                    <li class="py-2"><i class="fa fa-check text-primary mr-3"></i>Easy and free registration process</li>
                    <li class="py-2"><i class="fa fa-check text-primary mr-3"></i>Match with like-minded roommates or find a suitable room</li>
                    <li class="py-2"><i class="fa fa-check text-primary mr-3"></i>Secure and trusted platform for safe connections</li>
                </ul>
            </div>
            <div class="col-lg-5">
                <div class="card border-0">
                    <div class="card-header bg-primary text-center p-4">
                        <h1 class="text-white m-0">Sign Up Now</h1>
                    </div>
                    <div class="card-body rounded-bottom bg-white p-5">
                        <form method="post" action="register.jsp">
                            <div class="form-group">
                                <input type="text" class="form-control p-4" placeholder="Your Name" required="required" name="txtname" pattern="^[A-Za-z ]*$" />
                            </div>
                            <div class="form-group">
                                <input type="email" class="form-control p-4" placeholder="Your Email" required="required" name="txtemail" pattern="[a-z0-9]+@[a-z]+\.[a-zA-Z]{2,}" />
                            </div>
                            <div class="form-group">
                                <input type="password" class="form-control p-4" placeholder="Enter Password" required="required" name="txtpass" />
                            </div>
                            <div class="form-group">
                                <select class="form-control p-4" required="required" name="userRole">
                                    <option value="" disabled selected>Select Your Role</option>
                                    <option value="Seeker">Seeker (Looking for a Room)</option>
                                    <option value="Lister">Lister (Listing a Room)</option>
                                </select>
                            </div>
                            <div>
                                <button class="btn btn-primary btn-block py-3" type="submit" name="btnsave">Sign Up Now</button>
                            </div>
                            <div align="center" class="p-4">
                                <a href="login.jsp">Already have an account?</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- Registration End -->
<%@include file="footer.jsp" %>
</body>
</html>
