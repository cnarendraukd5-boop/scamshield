package com.scamshield.servlet;

import java.io.IOException;
import java.util.List;

import com.scamshield.dao.AdminActivityLogDAO;
import com.scamshield.model.AdminActivityLog;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminActivityLogs")
public class AdminActivityLogServlet extends HttpServlet {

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

		if (session == null || session.getAttribute("adminEmail") == null) {
			response.sendRedirect("adminLogin.jsp");
			return;
		}

		try {

			List<AdminActivityLog> activities = activityDAO.getAllActivities();

			request.setAttribute("activities", activities);

			request.getRequestDispatcher("adminActivityLogs.jsp").forward(request, response);

		} catch (Exception e) {

			e.printStackTrace();

			throw new ServletException("Unable to retrieve admin activities", e);
		}
	}
}