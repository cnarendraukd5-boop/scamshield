package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.AdminDAO;
import com.scamshield.dao.AdminActivityLogDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminDAO adminDAO;
	private AdminActivityLogDAO activityDAO;

	@Override
	public void init() {

		adminDAO = new AdminDAO();
		activityDAO = new AdminActivityLogDAO();

	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		try {

			boolean isValid = adminDAO.validateAdmin(email, password);

			if (isValid) {

				HttpSession session = request.getSession();

				session.setAttribute("adminEmail", email);

				// Save Admin Login Activity
				activityDAO.saveActivity(email, "Admin Login", "Admin logged into ScamShield successfully.");

				response.sendRedirect("adminDashboard.jsp");

			} else {

				response.sendRedirect("adminLogin.jsp?error=invalid");

			}

		} catch (Exception e) {

			e.printStackTrace();

			response.sendRedirect("adminLogin.jsp?error=failed");

		}
	}
}