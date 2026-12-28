package com.scamshield.servlet;

import java.io.IOException;
import java.util.List;

import com.scamshield.dao.AdminReportDAO;
import com.scamshield.model.ScamReport;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/adminReports")
public class AdminReportsServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminReportDAO reportDAO;

	@Override
	public void init() {
		reportDAO = new AdminReportDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check admin login
		if (session == null || session.getAttribute("adminEmail") == null) {

			response.sendRedirect("adminLogin.jsp");
			return;
		}

		try {

			String searchText = request.getParameter("search");
			String scamType = request.getParameter("scamType");
			String statusId = request.getParameter("statusId");

			List<ScamReport> reports;

			if (searchText != null && !searchText.trim().isEmpty()) {

				reports = reportDAO.searchReports(searchText.trim());

			} else if (scamType != null && !scamType.trim().isEmpty()) {

				reports = reportDAO.getReportsByScamType(scamType.trim());

			} else if (statusId != null && !statusId.trim().isEmpty()) {

				reports = reportDAO.getReportsByStatus(Integer.parseInt(statusId));

			} else {

				reports = reportDAO.getAllReports();
			}

			// Send data to JSP
			request.setAttribute("reports", reports);
			request.setAttribute("searchText", searchText);
			request.setAttribute("selectedScamType", scamType);
			request.setAttribute("selectedStatusId", statusId);

			// Forward to admin reports page
			request.getRequestDispatcher("adminReports.jsp").forward(request, response);

		} catch (Exception e) {

			e.printStackTrace();

			throw new ServletException("Unable to retrieve scam reports", e);
		}
	}
}