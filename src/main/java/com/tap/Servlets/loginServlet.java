package com.tap.Servlets;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.tap.daoImpl.UserDAOImpl;
import com.tap.model.User;

@WebServlet("/loginServlet")
public class loginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        System.out.println("Login Attempt: " + email);

        if ("admin@gmail.com".equals(email) && "123".equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("role", "Admin");
            // Create a dummy user for admin to satisfy the JSP check
            User adminUser = new User();
            adminUser.setUsername("Admin");
            adminUser.setEmail("admin@gmail.com");
            session.setAttribute("loggedInUser", adminUser);

            response.sendRedirect("admin_dashboard.jsp");
            return;
        }

        UserDAOImpl userDAO = new UserDAOImpl();
        User validUser = userDAO.validateUser(email, password);

        if (validUser != null) {
            HttpSession session = request.getSession();
            session.setAttribute("loggedInUser", validUser);
            session.setAttribute("role", validUser.getRole());
            response.sendRedirect("restaurants");
        } else {
            response.sendRedirect("login.jsp?error=Invalid Credentials");
        }
    }
}
