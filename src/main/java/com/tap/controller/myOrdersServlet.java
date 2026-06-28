package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DAOIMPL.orderDAOIMPL;
import com.tap.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/myOrders")
public class myOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        orderDAOIMPL dao =
                new orderDAOIMPL();

        List<Order> orders =
                dao.getAllOrders();

        req.setAttribute(
                "orders",
                orders);

        req.getRequestDispatcher(
                "myOrders.jsp")
                .forward(req, resp);
    }
}