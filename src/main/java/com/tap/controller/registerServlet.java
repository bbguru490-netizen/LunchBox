package com.tap.controller;

import java.io.IOException;

import com.tap.DAOIMPL.registerDAOIMPL;
import com.tap.model.register;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/callingregisterservlet")
public class registerServlet extends HttpServlet

{
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
			String name = req.getParameter("name");
			String email = req.getParameter("email");
			String password = req.getParameter("password");
			
			register r = new register(name, email, password);
			
			registerDAOIMPL deo = new registerDAOIMPL();
			
			deo.addRegister(r);
			
			resp.sendRedirect("login.jsp");
			
//			resp.getWriter().println("registration is success");
	
	}
	
	
	
	
	

}
