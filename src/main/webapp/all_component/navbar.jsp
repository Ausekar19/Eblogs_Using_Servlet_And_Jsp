

<nav class="navbar navbar-expand-lg navbar-light ">
	<b><a class="navbar-brand" href="Index.jsp" style="font-size: 22px; color: white "><img width="48" height="48" src="https://img.icons8.com/doodle/48/blogger--v1.png" alt="blogger--v1"/> E-Blogs</a></b>
	<button class="navbar-toggler" type="button" data-toggle="collapse"
		data-target="#navbarSupportedContent"
		aria-controls="navbarSupportedContent" aria-expanded="false"
		aria-label="Toggle navigation">
		<span class="navbar-toggler-icon"></span>
	</button>

	<div class="collapse navbar-collapse" id="navbarSupportedContent">
		<ul class="navbar-nav mr-auto">
			<li class="nav-item"><a class="nav-link" href="home.jsp"><i
					class="fa fa-home" aria-hidden="true"></i> Home <span
					class="sr-only">(current)</span></a></li>
			<li class="nav-item"><a class="nav-link" href="addblogs.jsp"><i
					class="fa fa-plus-circle" aria-hidden="true"></i> Add Blogs</a></li>

<li class="nav-item"><a class="nav-link" href=""><i class="fa fa-refresh" aria-hidden="true"></i> Refresh</a></li>

			<li class="nav-item"><a class="nav-link" href="showblogs.jsp"><i
					class="fa fa-address-book-o" aria-hidden="true"></i> Show Blogs</a></li>
		</ul>

		<%
		com.user.UserDetails user = (com.user.UserDetails) session.getAttribute("userD");

		if(user != null) {	
		%>
		<a href="" class="btn btn-light my-2 my-sm-0 mr-2" data-toggle="modal"
			data-target="#exampleModal" type="submit"><i
			class="fa fa-user-circle" aria-hidden="true"></i> <%=user.getName()%></a>
		<a href="LogoutServlet" class="btn btn-light my-2 my-sm-0"
			type="submit"><i class="fa fa-user-plus" aria-hidden="true"></i>
			Logout</a>
			
			<!-- Button trigger modal -->
			<!-- Modal -->
	<div class="modal fade" id="exampleModal" tabindex="-1" role="dialog"
		aria-labelledby="exampleModalLabel" aria-hidden="true" style="color: black"> 
		<div class="modal-dialog" role="document">
			<div class="modal-content">
				<div class="modal-header">
					<h5 class="modal-title" id="exampleModalLabel">User Details</h5>
					<button type="button" class="close" data-dismiss="modal"
						aria-label="Close">
						<span aria-hidden="true">&times;</span>
					</button>
				</div>
				<div class="modal-body">

					<div class="container text-center">

						<i class="fa fa-user fa-3x"></i>
						<h5></h5>
						<table class="table">
							<tbody>
								<tr>
									<th>User Id</th>
										<td><%= user.getId() %></td>
								</tr>

								<tr>
									<th>Full Name</th>
									<td><%= user.getName() %></td>
								</tr>

								<tr>
									<th>Email Id</th>
									<td><%= user.getEmail() %></td>
								</tr>

							</tbody>
						</table>

						<div>
							<button type="button" class="btn btn-secondary"
								data-dismiss="modal">Close</button>

						</div>

                     </div>
					</div>
					
				</div>
			</div>
			</div>
			<%
			} else {
			%>
			<a href="login.jsp" class="btn btn-light my-2 my-sm-0 mr-2"
				type="submit"><i class="fa fa-user-circle" aria-hidden="true"></i>
				Login</a> <a href="register.jsp" class="btn btn-light my-2 my-sm-0"
				type="submit"><i class="fa fa-user-plus" aria-hidden="true"></i>
				Register</a>
			<%
		}
		%>
	</div>		
</nav>

