package com.tap.Servlets;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.tap.daoImpl.MenuDAOImpl;
import com.tap.daoImpl.RestaurantDAOImpl;
import com.tap.model.MenuItem;
import com.tap.model.Restaurant;

@WebServlet("/AdminActionServlet")
public class AdminActionServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("addRestaurant".equals(action)) {
            addRestaurant(request, response);
        } else if ("addMenu".equals(action)) {
            addMenu(request, response);
        }
       

    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("deleteRestaurant".equals(action)) {
            deleteRestaurant(request, response);
        }
    }


    private void addRestaurant(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String name = request.getParameter("name");
        String cuisine = request.getParameter("cuisine");
        String address = request.getParameter("address");
        int time = Integer.parseInt(request.getParameter("time"));
        String image = request.getParameter("image");

        Restaurant r = new Restaurant();
        r.setName(name);
        r.setCuisineType(cuisine);
        r.setAddress(address);
        r.setDeliveryTime(time);
        r.setRating(4.5); // Default rating
        r.setActive(true);
        r.setImagePath(image);

        RestaurantDAOImpl dao = new RestaurantDAOImpl();
        dao.addRestaurant(r);

        response.sendRedirect("admin_dashboard.jsp?msg=Restaurant Added");
    }

    private void addMenu(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));
        String itemName = request.getParameter("itemName");
        double price = Double.parseDouble(request.getParameter("price"));
        String description = request.getParameter("description");
        String image = request.getParameter("image");

        MenuItem m = new MenuItem();
        m.setRestaurantId(restaurantId);
        m.setItemName(itemName);
        m.setPrice(price);
        m.setDescription(description);
        m.setAvailable(true);
        m.setImagePath(image);

        MenuDAOImpl dao = new MenuDAOImpl();
        int result = dao.addMenu(m);

        if (result > 0) {
            System.out.println("Menu Item Added Successfully: " + itemName);
            response.sendRedirect("admin_dashboard.jsp?msg=Menu Item Added");
        } else {
            System.err.println("Failed to Add Menu Item: " + itemName);
            response.sendRedirect("admin_dashboard.jsp?error=Failed to Add Menu Item");
        }
    }
    
    private void deleteRestaurant(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));

        RestaurantDAOImpl dao = new RestaurantDAOImpl();
        int result = dao.deleteRestaurant(restaurantId);

        if (result > 0) {
            response.sendRedirect("admin_dashboard.jsp?msg=Restaurant Deleted");
        } else {
            response.sendRedirect("admin_dashboard.jsp?msg=Delete Failed");
        }
    }

}
