<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<style type="text/css">
.back-img {
	background: url("https://i.pinimg.com/736x/7c/c2/7a/7cc27a556dbb1efb833a74a6a7dda1b7.jpg");
	height: 772px;
	width: 1538.4px ; 
	background-repeat: center no-repeat;
	background-size: cover;
	 padding-top:20px;
}
#d1{
     margin-top: 30px;
}
</style>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Login page</title>


<%@include file="all_component/allcss.jsp"%>

</head>
<body>
	
	<div  class="container-fluid back-img">
	<%@include file="all_component/navbar.jsp"%>
		<div  class="row">
			<div id="d1" class="col-md-4 offset-md-4">

				<div class="card mt-4		">
					<div class="card-header text-center text-dark"  style="background-color: #97935e;">
						<i class="fa fa-sign-in" aria-hidden="true"></i>
						<h5>Login</h5>
					</div>
					
					

					
					<% 
					String invalidMsg=(String)session.getAttribute("login_failed");
					 if(invalidMsg != null)
					 {%>
						 <div class="alert alert-danger" role="alert"><%=invalidMsg%></div> 
					 <% 
					 session.removeAttribute("login_failed");
					 }
					%>	
					
				

					<div class="card-body">
						<form action="LoginServlet" method="post">
							
							<div class="form-group">
								<label>Enter Email</label> <input type="email"
									class="form-control" id="exampleInputEmail1"
									aria-describedby="emailHelp" name="uemail"
									placeholder="Enter email"> <small id="emailHelp"
									class="form-text text-muted"></small>

							</div>
							<div class="form-group">
								<label for="exampleInputPassword1">Enter Password</label> <input
									type="password" class="form-control" id="exampleInputPassword1"
									name="upassword" placeholder="Password" required="required">
							</div>

							<button type="submit"
								class="btn btn-primary badge-pill btn-block" style="color:black">Login</button><br>
								
							 <div class="form-control" align="center" style="border: none;">Don't have an account? <a href="register.jsp" id="register">Register Now</a></div>	
						</form>
					</div>

				</div>
			</div>
		</div>
		<%@include file="all_component/footer.jsp" %>
	</div>
</body>
</html>
