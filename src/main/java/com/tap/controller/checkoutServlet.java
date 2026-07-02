package com.tap.controller;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.HashMap;

import com.tap.DAOIMPL.orderDAOIMPL;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.register;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class checkoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        HashMap<Integer, CartItem> cart =
                (HashMap<Integer, CartItem>)
                session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect("cart.jsp");
            return;
        }

        register user =
                (register) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String payment =
                req.getParameter("payment");

        int totalAmount = 0;
        int restaurantId = 0;

        for (CartItem item : cart.values()) {

            totalAmount +=
                    item.getMenu().getPrice()
                    * item.getQuantity();

            restaurantId =
                    item.getMenu()
                        .getRestaurantId();
        }

        Order order = new Order();

        // IMPORTANT
        order.setUserId(
                user.getUserId());

        order.setRestaurantId(
                restaurantId);

        order.setOrderDate(
                new Timestamp(
                        System.currentTimeMillis()));

        order.setTotalAmount(
                totalAmount);

        order.setStatus(
                "Pending");

        order.setPayment(
                payment);

        orderDAOIMPL dao =
                new orderDAOIMPL();

        dao.addOrder(order);

        session.removeAttribute("cart");

        resp.sendRedirect("orderSuccess.jsp");
    }
}