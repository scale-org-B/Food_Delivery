package com.tap.Servlets;

import java.io.IOException;
import java.util.List;

import com.tap.daoImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/restaurants")
public class RestaurantsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        // Check if user is logged in
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            // User not logged in, redirect to login page
            resp.sendRedirect("login.jsp?error=Please login to view restaurants");
            return;
        }

        // User is logged in, fetch restaurants
        RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();
        List<Restaurant> allRestaurants = restaurantDAO.getAllRestaurants();

        // Set restaurants as request attribute
        req.setAttribute("allRestaurants", allRestaurants);

        // Forward to restaurants.jsp
        RequestDispatcher rd = req.getRequestDispatcher("restaurants.jsp");
        rd.forward(req, resp);
    }
}
