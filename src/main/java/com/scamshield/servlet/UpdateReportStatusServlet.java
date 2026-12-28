package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.AdminReportDAO;
import com.scamshield.dao.AdminActivityLogDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateReportStatus")
public class UpdateReportStatusServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private AdminReportDAO reportDAO;
	private AdminActivityLogDAO activityDAO;

	@Override
	public void init() {

		reportDAO = new AdminReportDAO();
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

			int reportId = Integer.parseInt(request.getParameter("reportId"));

			int statusId = Integer.parseInt(request.getParameter("statusId"));

			if (statusId != 2 && statusId != 3) {

				response.sendError(HttpServletResponse.SC_BAD_REQUEST);

				return;
			}

			boolean updated = reportDAO.updateReportStatus(reportId, statusId);

			if (updated) {

				// Record report approval or rejection
				String activity;
				String description;

				if (statusId == 2) {

					activity = "Report Approved";

					description = "Admin approved scam report ID: " + reportId;

				} else {

					activity = "Report Rejected";

					description = "Admin rejected scam report ID: " + reportId;

				}

				activityDAO.saveActivity(adminEmail, activity, description);

				response.sendRedirect("adminReports?success=true");

			} else {

				response.sendRedirect("adminReports?error=failed");

			}

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST);

		} catch (Exception e) {

			e.printStackTrace();

			throw new ServletException("Unable to update report status", e);

		}
	}
}