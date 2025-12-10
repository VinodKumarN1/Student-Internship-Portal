package com.iss.controller;

import java.io.IOException;

import com.iss.dao.UserDAO;
import com.iss.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class StudentRegisterServlet extends HttpServlet
{
	//Load and Instantiate the object DAO
	private UserDAO userDAO;
	
	//Initialize the object DAO 
	public void init() {
		userDAO = new UserDAO();
	}
	
	//service()
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
	throws ServletException, IOException 
	{
		//first get all parameters of Student from the form
		Student student = new Student();
        student.setUsn(request.getParameter("USN"));
        student.setName(request.getParameter("Name"));
        student.setEmail(request.getParameter("Email"));
        student.setPassword(request.getParameter("Password")); // Add password confirmation logic here
        student.setPhone(Long.parseLong(request.getParameter("Phone")));
        student.setDepartment(request.getParameter("Department"));
        student.setGrad(Integer.parseInt(request.getParameter("Grad")));
		
        //second call the DAO
        boolean success = userDAO.registerStudent(student);//check for true or false return value
        
        //third Redirect if details are received  
        if(success) {
        	response.sendRedirect("Studentlogin.jsp?reg=success");
        }else{
        	request.setAttribute("errorMessage", "Registration failed. USN or Email may already exist.");
            request.getRequestDispatcher("Studentreg.jsp").forward(request, response);
        }
	}
	

}
