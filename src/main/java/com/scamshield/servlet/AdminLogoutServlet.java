package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.AdminActivityLogDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminLogout")
public class AdminLogoutServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminActivityLogDAO activityDAO;

	@Override
	public void init() {
		activityDAO = new AdminActivityLogDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session != null) {

			// Get admin email before destroying session
			String adminEmail = (String) session.getAttribute("adminEmail");

			// Save Admin Logout Activity
			if (adminEmail != null) {

				activityDAO.saveActivity(adminEmail, "Admin Logout", "Admin logged out from ScamShield successfully.");
			}

			// Destroy session
			session.invalidate();
		}

		response.sendRedirect("adminLogin.jsp");
	}
}