package com.tap.Servlets;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		String username = req.getParameter("username");
		String password = req.getParameter("password");
		String role = req.getParameter("role");

		// ✅ Always use .equals() for String comparison
		if ("super_admin".equals(role) &&
				"Vaibhav".equals(username) &&
				"123".equals(password)) {

			// create session
			HttpSession session = req.getSession();
			session.setAttribute("loggedInUser", username);
			session.setAttribute("role", "Admin");

			// redirect to dashboard
			resp.sendRedirect("admin_dashboard.jsp");

		} else {

			// login failed
			resp.sendRedirect("adminLogin.html?error=1");

		}

	}
}
