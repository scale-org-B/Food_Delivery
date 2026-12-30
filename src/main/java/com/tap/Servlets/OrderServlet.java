package com.tap.Servlets;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.Date;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.tap.daoImpl.OrderDAOImpl;
import com.tap.daoImpl.OrderItemImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.User;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        User user = (User) session.getAttribute("loggedInUser");

        if (cart != null && user != null && !cart.getItems().isEmpty()) {

            String paymentMode = request.getParameter("paymentMode");
            double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));
            // Address can be updated here if sent from checkout form

            // 1. Create Order
            Order order = new Order();
            order.setUserId(user.getUserId());
            order.setRestaurantId(cart.getItems().values().iterator().next().getRestaurantId()); // Assuming single
                                                                                                 // restaurant order
            order.setTotalAmount(totalAmount);
            order.setStatus("Pending");
            order.setPaymentMode(paymentMode);
            // order.setOrderDate(new Timestamp(new Date().getTime())); // DAO might handle
            // this or DB generic

            OrderDAOImpl orderDAO = new OrderDAOImpl();
            int orderId = orderDAO.placeOrder(order); // Changed from addOrder to PlaceOrder

            // 2. Add Order Items
            if (orderId > 0) {
                OrderItemImpl orderItemDAO = new OrderItemImpl();
                for (CartItem cartItem : cart.getItems().values()) {
                    OrderItem orderItem = new OrderItem();
                    orderItem.setOrderId(orderId);
                    orderItem.setMenuId(cartItem.getItemId());
                    orderItem.setQuantity(cartItem.getQuantity());
                    orderItem.setTotalAmount(cartItem.getPrice() * cartItem.getQuantity()); // Set total amount, model
                                                                                            // doesn't have setPrice

                    orderItemDAO.addOrderItem(orderItem);
                }

                // 3. Clear Cart
                session.removeAttribute("cart");

                // 4. Redirect to Confirmation
                response.sendRedirect("order_confirmation.jsp?orderId=" + orderId);
            } else {
                response.sendRedirect("checkout.jsp?error=Order Placement Failed");
            }

        } else {
            response.sendRedirect("login.jsp");
        }
    }
}
