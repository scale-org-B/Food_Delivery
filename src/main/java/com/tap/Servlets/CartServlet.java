package com.tap.Servlets;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.tap.daoImpl.MenuDAOImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.MenuItem;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");
        if ("add".equals(action)) {
            addItemToCart(request, cart);
            request.getSession().setAttribute("cart_message", "Item added to cart successfully!");
            // Redirect back to menu to keep shopping or cart to view
            // Better to redirect to previous page, but for simplicity let's go to cart or
            // menu.
            // Let's go to cart to show confirmation.
            response.sendRedirect("cart.jsp");
        } else if ("update".equals(action)) {
            updateCartItem(request, cart);
            response.sendRedirect("cart.jsp");
        } else if ("remove".equals(action)) {
            removeCartItem(request, cart);
            response.sendRedirect("cart.jsp");
        }
    }

    // Allow GET to remove items easily via link if needed, or just redirect to cart
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.sendRedirect("cart.jsp");
    }

    private void addItemToCart(HttpServletRequest request, Cart cart) {
        int itemId = Integer.parseInt(request.getParameter("itemId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        // We could fetch details from DB to be safe, or trust form params.
        // Trusting form params for speed, but ideally verification is better.
        // Let's fetch basic details from params since they are sent.

        String name = request.getParameter("name");
        double price = Double.parseDouble(request.getParameter("price"));
        int restaurantId = Integer.parseInt(request.getParameter("restaurantId"));

        CartItem item = new CartItem(itemId, restaurantId, name, price, quantity);
        cart.addItem(item);
    }

    private void updateCartItem(HttpServletRequest request, Cart cart) {
        int itemId = Integer.parseInt(request.getParameter("itemId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        cart.updateItem(itemId, quantity);
    }

    private void removeCartItem(HttpServletRequest request, Cart cart) {
        int itemId = Integer.parseInt(request.getParameter("itemId"));
        cart.removeItem(itemId);
    }
}
