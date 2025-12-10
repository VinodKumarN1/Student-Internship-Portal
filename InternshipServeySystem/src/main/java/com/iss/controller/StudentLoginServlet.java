package com.iss.controller;

import java.io.IOException;

import com.iss.dao.UserDAO;
import com.iss.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/studentLogin")
public class StudentLoginServlet extends HttpServlet
{
	private UserDAO userDAO;
	
	public void init() {
		userDAO = new UserDAO();
	}
	
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException 
	{
		String usn  = request.getParameter("USN");
		String pass = request.getParameter("Password");
		
		Student student = userDAO.validateStudent(usn, pass);
		
		if(student != null) {
			HttpSession session = request.getSession();
			session.setAttribute("user", student);
			session.setAttribute("userType", "student");
			
			response.sendRedirect("studentDashboard.jsp");
		}
		else {
			request.setAttribute("errorMessage", "Invalid USN or Password.");
			request.getRequestDispatcher("Studentlogin.jsp").forward(request, response);
		}
		
	}

}
