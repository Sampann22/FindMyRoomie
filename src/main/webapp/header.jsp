  <!-- Topbar Start -->
  
    
    <!-- Topbar End -->

   <!-- Navbar Start -->
	    <div class="container-fluid position-relative nav-bar p-0 ">
        <div class="container-lg position-relative p-0 px-lg-3" style="z-index: 9;">
            <nav class="nav navbar   navbar-expand-lg bg-light navbar-light shadow-lg py-3 py-lg-0 pl-3 pl-lg-5   navbar-fixed-top">
                <a href="" class="navbar-brand">
                    <h1 class="m-0 text-primary" ><span class="text-dark">F.Y.</span>R.E.</h1>
                </a>
                <button type="button" class="navbar-toggler" data-toggle="collapse" data-target="#navbarCollapse">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse justify-content-between px-3" id="navbarCollapse">
                    <div class="navbar-nav ml-auto py-0">
                    
                        <a href="index.jsp" class="nav-item nav-link ">Home</a>
                        <a href="about.jsp" class="nav-item nav-link">About</a>
                       
					<% if(session.getAttribute("semail")==null && session.getAttribute("lemail")==null){ %>
                        <a href="register.jsp" class="nav-item nav-link">Sign up</a>
                        <a href="login.jsp" class="nav-item nav-link">Login</a>
                       	<% }
					else{
						 
						if(session.getAttribute("lemail")!=null){
						%>
					<a href="myrequests.jsp" class="nav-item nav-link">My Requests</a>
					<% }else{ %>
					<a href="match.jsp" class="nav-item nav-link">Match</a>
					<% } %>
					<a href="chatlist.jsp" class="nav-item nav-link"> Messages </a>
					<a href="profile.jsp" class="nav-item nav-link">Profile</a>
					<a href="logout.jsp" class="nav-item nav-link">Log out</a>
                       	
						<% 
			 
						
					}
                        %>  
                        
                          </div>
                    </div>
                    </nav>
                </div>
            
        </div>
   
    <!-- header  -->

    
  
    <!-- Navbar End -->
