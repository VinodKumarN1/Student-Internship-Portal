package com.iss.controller;

import java.io.IOException;

import com.iss.dao.UserDAO;
import com.iss.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet
{
	private UserDAO userDAO;
	
	public void init() {
		userDAO = new UserDAO();
	}
	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		
		String adminId = request.getParameter("AdminID");
		String pass = request.getParameter("Password");
		
		Admin admin = userDAO.validateAdmin(adminId, pass);
		
		if(admin != null) {
			HttpSession session = request.getSession();
			session.setAttribute("user", admin);
			session.setAttribute("userType", "admin");
			
			response.sendRedirect("adminDashboard.jsp");
		}
		else {
			request.setAttribute("errorMessage", "Invalid Admin ID or Password.");
			request.getRequestDispatcher("Alogin.jsp").forward(request, response);
		}
		
	}

}
