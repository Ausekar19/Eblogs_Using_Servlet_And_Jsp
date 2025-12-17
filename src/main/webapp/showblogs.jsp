
<!DOCTYPE html>
<%@page import="com.user.Post"%>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style type="text/css">
.back-img{
height: 100%; 
width: 1538.4px ;
 background-image: linear-gradient(rgba(63, 24, 61, 0.7),rgba(23, 34, 79, 0.7));
 background-position: center ;
 background-size: cover; 
 background-repeat: no-repeat;
 padding-top:20px;
 padding-bottom:40px;
color: black; 		  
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
	
	if (user1 == null) {
		response.sendRedirect("login.jsp");
		session.setAttribute("login_error", "Please Login..");
	}
	%>
		
	<%@include file="all_component/navbar.jsp"%>
	<%
		String updateMsg = (String)session.getAttribute("UpdateMsg");
	
	   if(updateMsg !=null)
	   {%>
		   <div class="alert alert-success" role="alert"><%= updateMsg%></div>
	   <%
	   session.removeAttribute("UpdateMsg");
	   }
	
	
	
	%>
	
	<%
		String delMsg = (String)session.getAttribute("DeleteMsg");
	
	   if(delMsg !=null)
	   {%>
		   <div class="alert alert-success" role="alert"><%= delMsg%></div>
	   <%
	   session.removeAttribute("DeleteMsg");
	   }
	
	
	
	%>
	
	

	<div class="container"></div>
	<h2 class="text-center">All Blogs:</h2>

	<div class="row">
		<div class="col-md-12">
		
		<%
                   if(user1 !=null)
                   {
                	
                	   java.util.List<Post> post   =com.DAO.PostDAO.showBlogs(user1.getId());
                 
                        for(Post po : post)
                        {%>
                        	
                        		<div class="card mt-3">

				<img alt="" src="img/bg1.jpeg" class="card-img-top mt-2 mx-auto"
					style="max-width: 150px;">

                <div class="card-body p-4">
                
                
                
                   <h5 class="card-title "><%=po.getTitle() %></h5>
                  <%=po.getContent() %>
                   
                   <p>
                      <b class="text-success">Published By: <%=user1.getName() %></b>
                      <b class="text-primary"></b>
                   
                   </p>
                   
                   <p>
                   <b class="text-success">Published Date: <%=po.getPdate() %></b>
                      <b class="text-success"></b>
                   
                   </p>
                   	<div class="container text-center mt-2">
                   	   <a href="DeleteServlet?note_id=<%=po.getId() %>" class="btn btn-danger">Delete</a>
                       
                        <a href="edit.jsp?note_id=<%=po.getId() %>" class="btn btn-primary">Edit</a>
                  
                   	</div>
                      </div>

                  </div>
                        	
               <%
                        }
                   }
                %>
		


		</div>

	</div>
	</div>

</body>
</html>