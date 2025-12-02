<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@page import="classfile.Mylib"%>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@include file="head.jsp" %>
<%
if(request.getParameter("btn")!=null)
{
String email=request.getParameter("txtemail");
String pass=request.getParameter("txtpass");
Mylib obj=new Mylib();
if(obj.exists("select * from tbadmin where aemail='"+email+"' and apass='"+pass+"'"))
{	
	response.sendRedirect("addcategory.jsp");
}
else
{
	%>
	<script>
	alert("Invalid email and pass ");
	</script>
	
	
	<% 
}
}
%>


<form>
<div class="login-wrap">
  <h2>Login</h2>
  
  <div class="form">
    <input type="text" placeholder="Username" name="txtemail" />
    <input type="password" placeholder="Password" name="txtpass" />
    <button name="btn"> Sign in </button>
    
  </div>
</div>
</form>
</body>
</html>