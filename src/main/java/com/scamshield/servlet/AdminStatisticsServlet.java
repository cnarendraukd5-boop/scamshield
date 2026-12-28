package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.AdminReportDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminStatistics")
public class AdminStatisticsServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminReportDAO adminReportDAO;

	@Override
	public void init() {
		adminReportDAO = new AdminReportDAO();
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

			int totalReports = adminReportDAO.getTotalReports();
			int pendingReports = adminReportDAO.getPendingReports();
			int approvedReports = adminReportDAO.getApprovedReports();
			int rejectedReports = adminReportDAO.getRejectedReports();
			int totalUsers = adminReportDAO.getTotalUsers();

			request.setAttribute("totalReports", totalReports);
			request.setAttribute("pendingReports", pendingReports);
			request.setAttribute("approvedReports", approvedReports);
			request.setAttribute("rejectedReports", rejectedReports);
			request.setAttribute("totalUsers", totalUsers);

			request.getRequestDispatcher("adminStatistics.jsp").forward(request, response);

		} catch (Exception e) {

			e.printStackTrace();

			throw new ServletException("Unable to fetch admin statistics", e);
		}
	}
}