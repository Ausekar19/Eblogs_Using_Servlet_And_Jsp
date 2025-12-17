<%@ page import="java.sql.Connection" language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<style type="text/css">
.back-index{
height: 772px; 
width: 1538.4px ;
 background-image: linear-gradient(rgba(63, 24, 61, 0.7),rgba(23, 34, 79, 0.7)),url(img/index1.jpeg);
 background-position: center ;
 background-size: cover; 
 background-repeat: no-repeat;
 padding-top:20px;
 padding-bottom:40px;
color: #fff; 		  
}
.btn{
color:white;
}
</style>   


<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1" >
<title>Home Page</title>
<%@include file="all_component/allcss.jsp" %>
</head>
<body > 

	
	
	<div class="container-fluid back-index">
	 <%@include file="all_component/navbar.jsp" %>
	<div class="text-center" style="padding-top: 150px">

	<h1><img width="61" height="61" src="https://img.icons8.com/external-detailed-filled-line-rakhmat-setiawan/61/external-blog-seo-website-detailed-filled-line-rakhmat-setiawan.png" alt="external-blog-seo-website-detailed-filled-line-rakhmat-setiawan"/><i> E-Blogs - Create your blogs here.</i></h1><br>
	<a href="login.jsp" class="btn btn-dark" ><i class="fa fa-user" aria-hidden="true"></i> Login</a>
	 <a href="register.jsp" class="btn btn-dark"><i class="fa fa-user-plus" aria-hidden="true"></i> Register</a>
	 </div>
	  <%@include file="all_component/footer.jsp" %> 
</div>




</body>
</html>
