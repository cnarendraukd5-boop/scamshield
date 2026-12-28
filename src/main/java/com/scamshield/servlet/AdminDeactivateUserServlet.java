package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.AdminUserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminDeactivateUser")
public class AdminDeactivateUserServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminUserDAO adminUserDAO;

	@Override
	public void init() {
		adminUserDAO = new AdminUserDAO();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("adminEmail") == null) {
			response.sendRedirect("adminLogin.jsp");
			return;
		}

		try {

			int userId = Integer.parseInt(request.getParameter("id"));

			boolean deactivated = adminUserDAO.deactivateUser(userId);

			if (deactivated) {
				response.sendRedirect("adminUsers?message=deactivated");
			} else {
				response.sendRedirect("adminUsers?error=failed");
			}

		} catch (NumberFormatException e) {

			response.sendRedirect("adminUsers?error=invalid");
		}
	}
}