package com.tap.controller;

import java.io.IOException;

import com.tap.DAO.loginDAO;
import com.tap.DAOIMPL.loginDAOIMPL;
import com.tap.model.register;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callingloginservlet")
public class loginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        loginDAO dao = new loginDAOIMPL();

        register user =
                dao.getUser(email,password);

        if(user != null){

            HttpSession session =
                    req.getSession();

            session.setAttribute(
                    "user",
                    user);

            resp.sendRedirect(
                    "callrestaurantServlet");
        }
        else{

            req.setAttribute(
                    "error",
                    "Invalid Email or Password");

            req.getRequestDispatcher(
                    "login.jsp")
                    .forward(req, resp);
        }
    }
}