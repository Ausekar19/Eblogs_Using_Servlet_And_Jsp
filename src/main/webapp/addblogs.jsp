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
color: #212529; 		  
}

.form-group{
color: white;
font-size: large;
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
		<% 
					String postMsg=(String)session.getAttribute("post_msg");
					 if(postMsg != null)
					 {%>
						 <div class="alert alert-success" role="alert"><%=postMsg%></div> 
					 <% 
					 session.removeAttribute("post_msg");
					 }
					
					%>	
						
				<% 
					String FailedMsg=(String)session.getAttribute("post_msg");
					 if(FailedMsg != null)
					 { %>
						 <div class="alert alert-danger" role="alert"><%=FailedMsg %></div>
					 <%
					 session.removeAttribute("post_msg");
					 }%>
					 
					 </div>
	<form action="PostServlet" method="post">
	
  <div class="form-group">
	<input type="hidden" value="<%=user1.getId()%>" name="uid">
  </div>
  
  <div class="form-group">
    <label for="exampleFormControlTextarea1"><b>Title of the Blog :</b></label>
    <textarea class="form-control" id="exampleFormControlTextarea1" rows="2" name="title"></textarea>
  </div>
  
  <div class="form-group">
    <label for="exampleFormControlTextarea1"><b>Content of the Blog :</b></label>
    <textarea class="form-control" id="exampleFormControlTextarea1" rows="10" name="content"></textarea>
  </div>
  
   
  
  <button type="submit" class="btn" style="width: 130px; margin-left: 720px" >Add Blog</button><br>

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