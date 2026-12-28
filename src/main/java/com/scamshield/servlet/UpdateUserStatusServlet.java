package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.AdminUserDAO;
import com.scamshield.dao.AdminActivityLogDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateUserStatus")
public class UpdateUserStatusServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminUserDAO userDAO;
	private AdminActivityLogDAO activityDAO;

	@Override
	public void init() {
		userDAO = new AdminUserDAO();
		activityDAO = new AdminActivityLogDAO();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("adminEmail") == null) {

			response.sendRedirect("adminLogin.jsp");
			return;
		}

		String adminEmail = (String) session.getAttribute("adminEmail");

		try {

			int userId = Integer.parseInt(request.getParameter("userId"));

			String action = request.getParameter("action");

			boolean updated = false;
			String activity = "";
			String description = "";

			if ("activate".equals(action)) {

				updated = userDAO.activateUser(userId);

				activity = "User Activated";
				description = "Admin activated user account ID: " + userId;

			} else if ("deactivate".equals(action)) {

				updated = userDAO.deactivateUser(userId);

				activity = "User Deactivated";
				description = "Admin deactivated user account ID: " + userId;

			} else {

				response.sendError(HttpServletResponse.SC_BAD_REQUEST);
				return;
			}

			if (updated) {

				activityDAO.saveActivity(adminEmail, activity, description);

				response.sendRedirect("adminUserDetails?id=" + userId + "&success=true");

			} else {

				response.sendRedirect("adminUserDetails?id=" + userId + "&error=failed");

			}

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);

		} catch (Exception e) {

			e.printStackTrace();

			throw new ServletException("Unable to update user status", e);
		}
	}
}