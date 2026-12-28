package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.ScamReportDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private ScamReportDAO reportDAO;

	@Override
	public void init() {
		reportDAO = new ScamReportDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userEmail") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		String userEmail = (String) session.getAttribute("userEmail");

		try {
			int[] counts = reportDAO.getReportCountsByUserEmail(userEmail);

			System.out.println("Logged-in User: " + userEmail);
			System.out.println("Total Reports: " + counts[0]);
			System.out.println("Pending Reports: " + counts[1]);
			System.out.println("Approved Reports: " + counts[2]);
			System.out.println("Rejected Reports: " + counts[3]);

			request.setAttribute("totalReports", counts[0]);
			request.setAttribute("pendingReports", counts[1]);
			request.setAttribute("approvedReports", counts[2]);
			request.setAttribute("rejectedReports", counts[3]);

			request.getRequestDispatcher("dashboard.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
			throw new ServletException("Unable to load dashboard statistics", e);
		}
	}
}