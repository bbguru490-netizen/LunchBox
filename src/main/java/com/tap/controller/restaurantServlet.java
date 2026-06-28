package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DAOIMPL.restaurantDAOIMPL;
import com.tap.model.restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/callrestaurantServlet")
public class restaurantServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

	restaurantDAOIMPL restaurantDAOIMPL = new restaurantDAOIMPL();
	List<restaurant> allRestaurant = restaurantDAOIMPL.getAllRestaurant();
	
	req.setAttribute("allRestaurant", allRestaurant);
	
	RequestDispatcher rd = req.getRequestDispatcher("restaurant.jsp");
	rd.forward(req, resp);
	
	
	
	}
	
	
}
