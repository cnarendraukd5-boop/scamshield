package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.AdminUserDAO;
import com.scamshield.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminUserDetails")
public class AdminUserDetailsServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminUserDAO adminUserDAO;

	@Override
	public void init() {
		adminUserDAO = new AdminUserDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("adminEmail") == null) {
			response.sendRedirect("adminLogin.jsp");
			return;
		}

		try {
			int userId = Integer.parseInt(request.getParameter("id"));

			User user = adminUserDAO.getUserById(userId);

			if (user == null) {
				response.sendRedirect("adminUsers?error=notfound");
				return;
			}

			request.setAttribute("user", user);

			request.getRequestDispatcher("adminUserDetails.jsp").forward(request, response);

		} catch (NumberFormatException e) {
			response.sendRedirect("adminUsers?error=invalid");
		}
	}
}