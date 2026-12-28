package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/changePassword")
public class ChangePasswordServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private UserDAO userDAO;

	@Override
	public void init() {
		userDAO = new UserDAO();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userEmail") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		String email = (String) session.getAttribute("userEmail");

		String currentPassword = request.getParameter("currentPassword");
		String newPassword = request.getParameter("newPassword");
		String confirmPassword = request.getParameter("confirmPassword");

		if (currentPassword == null || currentPassword.isEmpty() || newPassword == null || newPassword.isEmpty()
				|| confirmPassword == null || confirmPassword.isEmpty()) {

			response.sendRedirect("changePassword.jsp?error=empty");
			return;
		}

		if (!newPassword.equals(confirmPassword)) {

			response.sendRedirect("changePassword.jsp?error=mismatch");
			return;
		}

		if (newPassword.length() < 8) {

			response.sendRedirect("changePassword.jsp?error=weak");
			return;
		}

		try {

			boolean changed = userDAO.changePassword(email, currentPassword, newPassword);

			if (changed) {

				response.sendRedirect("changePassword.jsp?success=true");

			} else {

				response.sendRedirect("changePassword.jsp?error=invalid");
			}

		} catch (Exception e) {

			e.printStackTrace();

			response.sendRedirect("changePassword.jsp?error=failed");
		}
	}
}