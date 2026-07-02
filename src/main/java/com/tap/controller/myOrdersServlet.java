package com.tap.controller;

import java.io.IOException;
import java.util.List;

import com.tap.DAOIMPL.orderDAOIMPL;
import com.tap.model.Order;
import com.tap.model.register;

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

        HttpSession session =
                req.getSession();

        register user =
                (register) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int userId =
                user.getUserId();

        orderDAOIMPL dao =
                new orderDAOIMPL();

        List<Order> orders =
                dao.getOrdersByUserId(userId);

        req.setAttribute(
                "orders",
                orders);

        req.getRequestDispatcher(
                "myOrders.jsp")
                .forward(req, resp);
//        System.out.println("Logged User ID = " + userId);
    }
}