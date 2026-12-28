package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.ScamReportDAO;
import com.scamshield.model.ScamReport;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/report")
public class ReportServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private ScamReportDAO reportDAO;

	@Override
	public void init() {
		reportDAO = new ScamReportDAO();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession(false);

		// Check user login
		if (session == null || session.getAttribute("userEmail") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		String userEmail = (String) session.getAttribute("userEmail");

		// Get form details
		String scamType = request.getParameter("scamType");
		String scamTitle = request.getParameter("scamTitle");
		String scamDescription = request.getParameter("scamDescription");
		String scamContact = request.getParameter("scamContact");
		String evidenceUrl = request.getParameter("evidenceUrl");

		// Validate required fields
		if (scamType == null || scamType.trim().isEmpty() || scamTitle == null || scamTitle.trim().isEmpty()
				|| scamDescription == null || scamDescription.trim().isEmpty()) {

			response.sendRedirect("report.jsp?error=empty");
			return;
		}

		// Create ScamReport object
		ScamReport report = new ScamReport(0, scamType.trim(), scamTitle.trim(), scamDescription.trim(),
				scamContact == null ? "" : scamContact.trim(), evidenceUrl == null ? "" : evidenceUrl.trim());

		// Save report into database
		boolean submitted = reportDAO.submitReport(report, userEmail);

		if (submitted) {
			response.sendRedirect("report.jsp?success=true");
		} else {
			response.sendRedirect("report.jsp?error=failed");
		}
	}
}