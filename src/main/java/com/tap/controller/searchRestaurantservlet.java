package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DAOIMPL.restaurantDAOIMPL;
import com.tap.model.restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/searchRestaurant")
public class searchRestaurantservlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        String keyword =
                req.getParameter("search");

        restaurantDAOIMPL dao =
                new restaurantDAOIMPL();

        List<restaurant> restaurants =
                dao.searchRestaurant(keyword);

        req.setAttribute(
                "allRestaurant",
                restaurants);

        req.getRequestDispatcher(
                "restaurant.jsp")
                .forward(req, resp);
    }
}
