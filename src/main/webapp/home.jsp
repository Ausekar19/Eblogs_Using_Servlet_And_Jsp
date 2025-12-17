<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style type="text/css">
.back-img{
height: 772px; 
width: 1538.4px ;
 background-image: linear-gradient(rgba(63, 24, 61, 0.7),rgba(23, 34, 79, 0.7)),url(img/index1.jpeg);
 background-position: center ;
 background-size: cover; 
 background-repeat: no-repeat;
 padding-top:20px;
 padding-bottom:40px;
color: white; 		  
}
.add-btn{
padding-top: 30px;
padding-left: 620px;
}
</style>
<%@include file="all_component/allcss.jsp" %>
</head>
<body>  
<div  class="container-fluid back-img">
	<%
		com.user.UserDetails user1 = (com.user.UserDetails) session.getAttribute("userD");

		if(user1 != null) {	
		%>
		
	<div>
	<%@include file="all_component/navbar.jsp"%>
						 
	</div>
	
	
	<form action="" method="post">
		<h1 style="padding-top: 240px; padding-left: 540px"><img width="61" height="61" src="https://img.icons8.com/external-detailed-filled-line-rakhmat-setiawan/61/external-blog-seo-website-detailed-filled-line-rakhmat-setiawan.png" alt="external-blog-seo-website-detailed-filled-line-rakhmat-setiawan"/><i>Write Your Blogs Here</i></h1><br>
	<div class="add-btn">
	<a href="addblogs.jsp" class="btn btn-dark" ><i class="fa fa-user" aria-hidden="true"></i> Add Blogs</a>
	 <a href="showblogs.jsp" class="btn btn-dark"><i class="fa fa-user-plus" aria-hidden="true"></i> Show Blogs</a>
</div>
  <%@include file="all_component/footer.jsp" %> 
</form>

<%
			} else {
			%>
			<%response.sendRedirect("login.jsp"); %>			
			<%
		}
		%>
</div>

</body>
</html>