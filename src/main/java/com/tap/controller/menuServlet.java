package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DAOIMPL.menuDAOIMPL;
import com.tap.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/menu")
public class menuServlet extends HttpServlet {
	
          @Override
        protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

          
          menuDAOIMPL menuDAOIMPL = new menuDAOIMPL();
          
          int RestaurantID = Integer.parseInt(req.getParameter("RestaurantID"));
          
          
          List<Menu> menuByRestaurantId = menuDAOIMPL.getMenuByRestaurantId(RestaurantID);
          
          req.setAttribute("menuByRestaurantId", menuByRestaurantId);
          
          RequestDispatcher rd = req.getRequestDispatcher("menu.jsp");
          
          rd.forward(req, resp);
          
          
          
          
          
          
          
          
          
          
          
          
          }
	

}
