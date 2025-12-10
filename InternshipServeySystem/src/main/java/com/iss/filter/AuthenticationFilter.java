package com.iss.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(urlPatterns = {"/studentDashboard.jsp", "/adminDashboard.jsp"})
public class AuthenticationFilter implements Filter
{
	@Override
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
			throws IOException, ServletException {
		
		HttpServletRequest req = (HttpServletRequest) request;
		HttpServletResponse res = (HttpServletResponse) response;
		HttpSession session = req.getSession(false);
		String requestURI = req.getRequestURI();
		
		boolean loggedIn = (session != null && session.getAttribute("user") != null);
        String userType = loggedIn ? (String) session.getAttribute("userType") : null;
        
        if (loggedIn) {
            if (requestURI.contains("studentDashboard") && userType.equals("student")) {
                chain.doFilter(request, response); // Allow student
            } else if (requestURI.contains("adminDashboard") && userType.equals("admin")) {
                chain.doFilter(request, response); // Allow admin
            } else {
                res.sendRedirect("index.jsp"); 
            }
        }
        else {
            // Not logged in, kick out
            if (requestURI.contains("studentDashboard")) {
                res.sendRedirect("Studentlogin.jsp");
            } else {
                res.sendRedirect("Alogin.jsp");
            }
        }
	}
	
	public void init(FilterConfig fConfig) throws ServletException {}
    public void destroy() {}

}
