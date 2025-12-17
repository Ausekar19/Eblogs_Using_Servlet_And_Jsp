package com.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.PostDAO;
import com.DAO.UserDAO;
import com.mysql.cj.Session;
import com.user.Post;
import com.user.UserDetails;

/**
 * Servlet implementation class PostServlet
 */
@WebServlet("/PostServlet")
public class PostServlet extends HttpServlet {
	protected void service(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		int uid = Integer.parseInt(request.getParameter("uid"));
		String title = request.getParameter("title");
		String content = request.getParameter("content");

		System.out.println(uid+" "+title+" "+content); 	
		PostDAO dao = new PostDAO();
			
		boolean f = false;
		try {
			f = dao.addBlog(title,content, uid);
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	
		
		if(f) {
			System.out.println("post added Successfully");
			response.sendRedirect("showblogs.jsp");
		}
		else {
			response.sendRedirect("addblogs.jsp");
		}
		

	}

}
