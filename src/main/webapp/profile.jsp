<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@page import="classfile.Mylib"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile Page</title>
<%@include file="head.jsp" %>
<%@include file="header.jsp" %>
</head>
<body>
    <!-- Profile Start -->
    <div class="container-fluid py-5">
        <div class="container py-5">
            <div class="text-center mb-3 pb-3">
                <h6 class="text-primary text-uppercase" style="letter-spacing: 5px;">Profile</h6>
                <h1>Complete Your Profile</h1>
            </div>
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="profile-form bg-white" style="padding: 30px;">
                        <div id="success"></div>
                        <form name="profileForm" id="profileForm" novalidate="novalidate" method="post">
                            <div class="form-row">
                                <div class="control-group col-sm-6">
                                    <label>Name:</label>
                                    <% 
                                    if (session.getAttribute("sid") != null) {
                                        String sname = (String) session.getAttribute("sname");
                                    %>
                                        <input type="text" class="form-control p-4" id="name" value="<%= sname %>" readonly />
                                    <% 
                                    } else { 
                                        String lname = (String) session.getAttribute("lname");
                                    %>
                                        <input type="text" class="form-control p-4" id="name" value="<%= lname %>" readonly />
                                    <% 
                                    } 
                                    %>
                                </div>

                                <div class="control-group col-sm-6">
                                    <label>Gender:</label>
                                    <select class="form-control p-4" id="Gender" name="gender" required="required"
                                            data-validation-required-message="Please select a preferred gender">
                                        <option value="" disabled selected>Select Gender</option>
                                        <option value="Male">Male</option>
                                        <option value="Female">Female</option>
                                        <option value="Other">Other</option>
                                    </select>

                                    <p class="help-block text-danger"></p>
                                </div>
                            </div>
                            <div class="control-group">
                                <label>Profession:</label>
                                <input type="text" class="form-control p-4" id="profession" name="profession" placeholder="Your Profession"
                                    required="required"
                                    data-validation-required-message="Please enter your profession" />
                                <p class="help-block text-danger"></p>
                            </div>
                            <div class="control-group">
                                <label>Age:</label>
                                <input type="text" class="form-control p-4" id="age" name="age" placeholder="Your Age"
                                    required="required"
                                    data-validation-required-message="Please enter your profession" />
                                <p class="help-block text-danger"></p>
                            </div>
                        <% 
                        if(session.getAttribute("sid")!=null){ // Show fields for seekers
                        %>
                            <div class="control-group">
                                <label>Pincode:</label>
                                <input type="text" class="form-control p-4" id="pincode" name="pincode" placeholder="Your Pincode"
                                    required="required"
                                    data-validation-required-message="Please enter your pincode" />
                                <p class="help-block text-danger"></p>
                            </div>
                            <div class="control-group">
                                <label>City:</label>
                                <input type="text" class="form-control p-4" id="city" name="city" placeholder="Want room in which city?"
                                    required="required"
                                    data-validation-required-message="Please enter your city" />
                                <p class="help-block text-danger"></p>
                            </div>
                          <%
                          }
                          %>
                            <div class="control-group">
                                <b><h5><label>Preferences:</label></h5></b>
                                <div class="form-row">
                                    <div class="control-group col-sm-6">
                                        <label>Preferred Gender:</label>
                                       <select class="form-control p-4" id="preferredGender" name="preferredgender" required="required"
                                            data-validation-required-message="Please select a preferred gender">
                                            <option value="" disabled selected>Select Gender</option>
                                            <option value="Male">Male</option>
                                            <option value="Female">Female</option>
                                            <option value="Other">Other</option>
                                            <option value="Any">Any</option>
                                        </select>
                                    </div>
                                    <div class="control-group col-sm-6">
                                        <label>Smoker:</label>
                                        <select class="form-control p-4" id="smoker" name="smoker" required="required"
                                            data-validation-required-message="Please select an option">
                                            <option value="" disabled selected>Smoker?</option>
                                            <option value="Yes">Yes</option>
                                            <option value="No">No</option>
                                            <option value="Doesn't Matter">Doesn't Matter</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="form-row">
                                    <div class="control-group col-sm-6">
                                        <label>Drinker:</label>
                                        <select class="form-control p-4" id="drinker" name="drinker" required="required"
                                            data-validation-required-message="Please select an option">
                                            <option value="" disabled selected>Drinker?</option>
                                            <option value="Yes">Yes</option>
                                            <option value="No">No</option>
                                            <option value="Doesn't Matter">Doesn't Matter</option>
                                        </select>
                                    </div>
                                    <div class="control-group col-sm-6">
                                        <label>Preferred Age:</label>
                                        <input type="text" class="form-control p-4" id="preferredage" name="preferredage"
                                            placeholder="e.g., 20"
                                            required="required"
                                            data-validation-required-message="Please enter a prefeerred age" />
                                    </div>
                                </div>
                                <div class="control-group">
                                    <label>Preferred Profession:</label>
                                    <input type="text" class="form-control p-4" id="preferredProfession" name="preferredProfession"
                                        placeholder="Preferred Profession"
                                        required="required"
                                        data-validation-required-message="Please enter a preferred profession" />
                                </div>
                            </div>
                       <% 
                        if(session.getAttribute("lemail")!=null)
                        { // Show room listing fields for listers
                        %>
                                <b><h5><label>Room Information:</label></h5></b>
                                <div class="control-group">
                                
                                    <label>Pincode:</label>
                                    <input type="text" class="form-control p-4" id="rpincode" name="rpincode" placeholder="Enter Pincode" />
                                </div>
                                <div class="control-group">
                                    <label>City:</label>
                                    <input type="text" class="form-control p-4" id="rcity" name="rcity" placeholder="Enter City" />
                                </div>
                                <div class="control-group">
                                    <label>Rent:</label>
                                    <input type="text" class="form-control p-4" id="rrent" name="rrent" placeholder="Enter Rent" />
                                </div>
                                <div class="control-group">
                                    <label>Room Type:</label>
                                    <select class="form-control p-4" id="roomType" name="roomType">
                                        <option value="" selected>Select Room Type</option>
                                        <option value="PG">PG</option>
                                        <option value="1RK">1RK</option>
                                        <option value="1BHK">1BHK</option>
                                    </select>
                                </div>
                          <%
                            }
                          %>
                            <div class="text-center">
                                <button class="btn btn-primary py-3 px-4" type="submit" name="btnsave" id="saveProfileButton">Save Profile</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Profile End -->

<%@include file="footer.jsp" %>
<%
    // Initialize Mylib instance
    Mylib mylib = new Mylib();

    // Check if the Save button was pressed
    if (request.getParameter("btnsave") != null) {
        // Retrieve common fields from the form
        String gender = request.getParameter("gender");
		String profession = request.getParameter("profession");
        String age = request.getParameter("age");
        String preferredGender = request.getParameter("preferredgender");
        String smoker = request.getParameter("smoker");
        String drinker = request.getParameter("drinker");
        String preferredAge = request.getParameter("preferredage");
        String preferredProfession = request.getParameter("preferredProfession");
		System.out.println(preferredGender);
        // Retrieve session attributes to determine if user is seeker or lister
        Integer sidInteger = (Integer) session.getAttribute("sid");
		String sid = (sidInteger != null) ? sidInteger.toString() : null;
		
		try {
		    if (sid != null) {
		        int s = Integer.parseInt(sid);
		        // Proceed with using the sid
		    }
		} catch (NumberFormatException e) {
		    // Handle invalid number format
		    e.printStackTrace();
		}

        String lemail = (String) session.getAttribute("lemail");
        Integer lidInteger=(Integer)session.getAttribute("lid");
        String lid = (lidInteger != null) ? lidInteger.toString() : null;

        try {
            if (sid != null) { // If user is a seeker
                // Additional fields specific to seekers
                
		        String pincode = request.getParameter("pincode");
		        String city = request.getParameter("city");
                

                // Construct update query for seekers
                String updateQuery = "UPDATE seeker SET " +
				                	"spin = '" + pincode + "', " +
				                    "scity = '" + city + "', " +
                                     "sgender = '" + gender + "', " +
                                     "sprof = '" + profession + "', " +
                                     "sage = '" + age + "' WHERE sid = '" + sid + "';";
                		
                String updatePreferences = "insert into preferences (sid, pgender, smoker, drinker, page, pprof) " +
                        "values('" + sid + "', '" + preferredGender + "', '" + smoker + "', '" + drinker + "', '" + preferredAge + "', '" + preferredProfession + "')";


                // Execute the update query
                mylib.dml(updateQuery);
                mylib.dml(updatePreferences);
                out.println("<script>alert('Seeker profile updated successfully.');</script>");
            } else if (lemail != null) { // If user is a lister
                // Additional fields specific to listers
                String city = request.getParameter("rcity");
                String rent = request.getParameter("rrent");
                String pin = request.getParameter("rpincode");
                int pinc = Integer.parseInt(pin);
                String roomType = request.getParameter("roomType");

                // Construct update query for listers
                String updateQuery = "UPDATE lister SET " +
                                     "lgender = '" + gender + "', " +
                                     "lprof = '" + profession + "', " +
                                     "lage = '" + age + "', " +
                                     "lpin = '" + pinc + "', " +
                                     "lcity = '" + city + "', " +
                                     "lrent = '" + rent + "', " +
                                     "rtype = '" + roomType + "' WHERE lemail = '" + lemail + "';";
             // Update preferences for listers
                String updatePreferences = "insert into preferences (lid, pgender, smoker, drinker, page, pprof) " +
                        "values('" + lid + "', '" + preferredGender + "', '" + smoker + "', '" + drinker + "', '" + preferredAge + "', '" + preferredProfession + "')";


                // Execute the update query
                mylib.dml(updateQuery);
                mylib.dml(updatePreferences);
                out.println("<script>alert('Lister profile updated successfully.');</script>");
            } else {
                out.println("<script>alert('Error: User session not found.');</script>");
            }
        } catch (Exception ex) {
            ex.printStackTrace();
            out.println("<script>alert('An error occurred while updating the profile.');</script>");
        }
    }
%>


    

</body>
</html>
