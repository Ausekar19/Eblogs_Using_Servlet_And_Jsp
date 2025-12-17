package com.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.UserDAO;
import com.user.UserDetails;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

         request.getSession().invalidate();
         response.sendRedirect("login.jsp");
		
//		HttpSession session = request.getSession();
//		session.removeAttribute("addUser");
//		response.sendRedirect("login.jsp");
		
	}

}
