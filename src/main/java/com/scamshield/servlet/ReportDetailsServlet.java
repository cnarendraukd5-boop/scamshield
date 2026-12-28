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

@WebServlet("/reportDetails")
public class ReportDetailsServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private ScamReportDAO reportDAO = new ScamReportDAO();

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

			int reportId = Integer.parseInt(request.getParameter("reportId"));

			ScamReport report = reportDAO.getReportByIdAndEmail(reportId, userEmail);

			if (report == null) {
				response.sendRedirect("myReports?error=notfound");
				return;
			}

			request.setAttribute("report", report);

			request.getRequestDispatcher("reportDetails.jsp").forward(request, response);

		} catch (NumberFormatException e) {

			response.sendRedirect("myReports?error=invalid");

		} catch (Exception e) {

			throw new ServletException("Unable to retrieve report details.", e);
		}
	}
}