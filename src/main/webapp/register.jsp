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
<title>Register page</title>


<%@include file="all_component/allcss.jsp"%>

</head>
<body>
	
	<div  class="container-fluid back-img">
	<%@include file="all_component/navbar.jsp"%>
		<div  class="row">
			<div id="d1" class="col-md-4 offset-md-4">

				<div class="card mt-4		">
					<div class="card-header text-center text-dark"  style="background-color: #946060;">
						<i class="fa fa-user-plus fa-1x " aria-hidden="true"></i>
						<h5>Registration</h5>
					</div>
					
					<%  %>
					
					
					
					<% 
					String regMsg=(String)session.getAttribute("reg_success");
					 if(regMsg != null)
					 {%>
						 <div class="alert alert-success" role="alert"><%=regMsg%>Login<a href="login.jsp">Click Here</a></div> 
					 <% 
					 session.removeAttribute("reg_success");
					 }
					
					%>	
						
				<% 
					String FailedMsg=(String)session.getAttribute("reg_success");
					 if(FailedMsg != null)
					 { %>
						 <div class="alert alert-danger" role="alert"><%=FailedMsg %></div>
					 <%
					 session.removeAttribute("reg_success");
					 }%>	

					<div class="card-body">
						<form action="UserServlet" method="post">
							<div class="form-group">
								<label>Enter Full Name</label> <input type="text"
									class="form-control" id="exampleInputEmail1"
									aria-describedby="emailHelp" name="fname"
									placeholder="Enter full name">

							</div>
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
									name="upassword" placeholder="Password">
							</div>

							<button type="submit"
								class="btn btn-primary badge-pill btn-block" style="color:black">Register</button><br>
								
							 <div class="form-control" align="center" style="border: none;">Already have an account? <a href="login.jsp" id="login">Login Now</a></div>	
						</form>
					</div>

				</div>
			</div>
		</div>
		<%@include file="all_component/footer.jsp" %>
	</div>
</body>
</html>
