<%@ page import="java.sql.DriverManager" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.*" %>
<%@ page import="classfile.Mylib" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="classfile.Mylib" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<link rel="stylesheet" href="css/mdb.min.css" />
<body>
<%@include file="head.jsp" %>
<%@include file="header.jsp" %>
<section class="p-4 p-md-5" style="
    background-image: url(https://mdbcdn.b-cdn.net/img/Photos/Others/background3.webp);
  ">
  <div class="row d-flex justify-content-center">
    <div class="col-md-10 col-lg-8 col-xl-5">
      <div class="card rounded-3">
        <div class="card-body p-4">
          <div class="text-center mb-4">
            <h2>Payment</h2>
          </div>
          <form action="">
          <p class="fw-bold mb-4" align="center">SCAN QR</p>
          <center>
 		 <div class="col-3" align="center">
			<img class="img-fluid" src="img/QR.jpeg" alt="">
		</div>
		</center>
		
			<p class="fw-bold mb-4" align="center"><br>********************* OR **********************</p>
            <p class="fw-bold mb-4" align="center">ADD CARD</p>

            <div class="form-outline mb-4">
              <input type="text" id="formControlLgXsd" class="form-control form-control-lg"
                value="Anna Doe" />
              <label class="form-label" for="formControlLgXsd">Cardholder's Name</label>
            </div>

            <div class="row mb-4">
              <div class="col-7">
                <div class="form-outline">
                  <input type="text" id="formControlLgXM" class="form-control form-control-lg"
                    value="1234 5678 1234 5678" />
                  <label class="form-label" for="formControlLgXM">Card Number</label>
                </div>
              </div>
              <div class="col-3">
                <div class="form-outline">
                  <input type="password" id="formControlLgExpk" class="form-control form-control-lg"
                    placeholder="MM/YYYY" />
                  <label class="form-label" for="formControlLgExpk">Expire</label>
                </div>
              </div>
              <div class="col-2">
                <div class="form-outline">
                  <input type="password" id="formControlLgcvv" class="form-control form-control-lg"
                    placeholder="Cvv" />
                  <label class="form-label" for="formControlLgcvv">Cvv</label>
                </div>
              </div>
            </div>

            <button class="btn btn-success btn-lg btn-block" name="payment">Pay</button>
          </form>
        </div>
      </div>
    </div>
  </div>
</section>
 
<%
    // Display wishlist items 
if(request.getParameter("payment")!=null)
{
	// Database Connection
	Statement stmt = null;
	Connection con = null;
	ResultSet rs = null;

	try {
	    // Establish Database Connection
	    Class.forName("org.postgresql.Driver");
	    con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/dbtemplate", "postgres", "postgres");
	    stmt = con.createStatement();
	    
	    rs = stmt.executeQuery("SELECT * FROM tbwishlist where status=2  ");
		if(rs.next())
		{
 			int pid=rs.getInt("pid");
   		 Mylib l1=new Mylib();
    
   		// System.out.println(session.getAttribute("date"));
    l1.dml("update tbwishlist set status=3,date='"+session.getAttribute("date")+"'  where status=2 and  pid="+pid+" and uid="+session.getAttribute("uid")+""); 
	// response.sendRedirectnd("pay.jsp");
		%>
		<script>
		window.location.href="pay.jsp";
		</script>
		<% 
		
		}
	}catch (Exception e)
    {
        e.printStackTrace(); // Handle the exception as needed
    }

}

%>
<%@include file="footer.jsp" %>
</body>
</html>