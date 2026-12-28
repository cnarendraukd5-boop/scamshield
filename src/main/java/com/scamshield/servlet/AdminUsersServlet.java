package com.scamshield.servlet;

import java.io.IOException;
import java.util.List;

import com.scamshield.dao.AdminUserDAO;
import com.scamshield.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminUsers")
public class AdminUsersServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminUserDAO adminUserDAO;

	@Override
	public void init() throws ServletException {
		adminUserDAO = new AdminUserDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check Admin Login
		if (session == null || session.getAttribute("adminEmail") == null) {

			response.sendRedirect("adminLogin.jsp");
			return;
		}

		// Get All Registered Users
		// Search or Get All Registered Users
		String keyword = request.getParameter("keyword");

		List<User> users;

		if (keyword != null && !keyword.trim().isEmpty()) {

			users = adminUserDAO.searchUsers(keyword.trim());

		} else {

			users = adminUserDAO.getAllUsers();
		}
		request.setAttribute("users", users);

		// Forward to Admin Users Page
		request.getRequestDispatcher("adminUsers.jsp").forward(request, response);
	}
}