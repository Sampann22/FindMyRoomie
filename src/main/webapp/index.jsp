<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="utf-8">
    <title>F.Y.R.E. - Find Your Roomie</title>
  <%@include file="head.jsp" %>
   </head>

<body>
<%@include file="header.jsp" %>
<!-- Carousel Start -->
    <div class="container-fluid p-0">
        <div id="header-carousel" class="carousel slide" data-ride="carousel">
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <img class="w-100" src="img/room3.jpg" alt="Image">
                   <div class="carousel-caption d-flex flex-column align-items-center justify-content-center">
                        <div class="p-3" style="max-width: 900px;">
                            <h4 class="text-white text-uppercase mb-md-3">Find Your Roomie</h4>
                            <h1 class="display-3 text-white mb-md-4">Find your most compatible partner</h1>
                            <%if(session.getAttribute("sid")==null && session.getAttribute("lid")==null){ %>
                            <a href="register.jsp" class="btn btn-primary py-md-3 px-md-5 mt-2">Let's go</a>
                            <%}else{ %>
                             <a href="about.jsp" class="btn btn-primary py-md-3 px-md-5 mt-2">Let's go</a>
                             <%} %>
                        </div>
                    </div>
                </div>
            </div>
            <a class="carousel-control-prev" href="#header-carousel" data-slide="prev">
                <div class="btn btn-dark" style="width: 45px; height: 45px;">
                    <span class="carousel-control-prev-icon mb-n2"></span>
                </div>
            </a>
            <a class="carousel-control-next" href="#header-carousel" data-slide="next">
                <div class="btn btn-dark" style="width: 45px; height: 45px;">
                    <span class="carousel-control-next-icon mb-n2"></span>
                </div>
            </a>
        </div>
    </div>
    <!-- Carousel End -->
      
     
 
<%@include file="footer.jsp" %>
</body>
</html>