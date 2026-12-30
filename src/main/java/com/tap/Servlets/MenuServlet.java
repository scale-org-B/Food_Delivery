package com.tap.Servlets;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.tap.daoImpl.MenuDAOImpl;
import com.tap.model.MenuItem;

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String restaurantIdStr = request.getParameter("restaurantId");

        System.out.println("Processing Menu for Restaurant ID: " + restaurantIdStr);

        if (restaurantIdStr != null) {
            int restaurantId = Integer.parseInt(restaurantIdStr);
            MenuDAOImpl menuDAO = new MenuDAOImpl();
            List<MenuItem> menuList = menuDAO.getMenuByRestaurant(restaurantId);

            request.setAttribute("menuList", menuList);
            request.setAttribute("restaurantId", restaurantId); // Keep ID for reference

            RequestDispatcher dispatcher = request.getRequestDispatcher("menu.jsp");
            dispatcher.forward(request, response);
        } else {
            response.sendRedirect("home.jsp");
        }
    }
}
