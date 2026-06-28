package com.tap.controller;

import java.io.IOException;
import java.util.HashMap;

import com.tap.DAOIMPL.menuDAOIMPL;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class cartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        int menuId = Integer.parseInt(req.getParameter("menuId"));

        HttpSession session = req.getSession();

        HashMap<Integer, CartItem> cart =
                (HashMap<Integer, CartItem>) session.getAttribute("cart");

        if(cart != null && cart.containsKey(menuId)) {

            CartItem item = cart.get(menuId);

            if("increase".equals(action)) {

                item.setQuantity(item.getQuantity() + 1);

            } else if("decrease".equals(action)) {

                item.setQuantity(item.getQuantity() - 1);

                if(item.getQuantity() <= 0) {
                    cart.remove(menuId);
                }

            } else if("remove".equals(action)) {

                cart.remove(menuId);
            }

            session.setAttribute("cart", cart);
        }

        resp.sendRedirect("cart.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int menuId = Integer.parseInt(req.getParameter("menuId"));

        menuDAOIMPL dao = new menuDAOIMPL();

        Menu menu = dao.getMenuById(menuId);

        HttpSession session = req.getSession();

        HashMap<Integer, CartItem> cart =
                (HashMap<Integer, CartItem>) session.getAttribute("cart");

        if(cart == null) {
            cart = new HashMap<>();
        }

        if(cart.containsKey(menuId)) {

            CartItem item = cart.get(menuId);
            item.setQuantity(item.getQuantity() + 1);

        } else {

            cart.put(menuId, new CartItem(menu, 1));
        }

        session.setAttribute("cart", cart);

        resp.sendRedirect("cart.jsp");
    }
}