
package com.scamshield.servlet;

import java.io.IOException;
import java.util.List;

import com.scamshield.dao.ScamReportDAO;
import com.scamshield.model.ScamReport;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/myReports")
public class MyReportsServlet extends HttpServlet {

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

			// Get User Reports
			List<ScamReport> reports = reportDAO.getReportsByUserEmail(userEmail);

			request.setAttribute("reports", reports);

			// Get Report Statistics
			int[] counts = reportDAO.getReportCountsByUserEmail(userEmail);

			request.setAttribute("totalReports", counts[0]);
			request.setAttribute("pendingReports", counts[1]);
			request.setAttribute("approvedReports", counts[2]);
			request.setAttribute("rejectedReports", counts[3]);

			request.getRequestDispatcher("myReports.jsp").forward(request, response);

		} catch (Exception e) {

			e.printStackTrace();

			throw new ServletException("Unable to retrieve scam reports", e);
		}
	}
}