package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.UserDAO;
import com.scamshield.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/editProfile")
public class EditProfileServlet extends HttpServlet {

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

		String fullName = request.getParameter("fullName");
		String phone = request.getParameter("phone");

		if (fullName == null || fullName.trim().isEmpty() || phone == null || phone.trim().isEmpty()) {

			response.sendRedirect("editProfile.jsp?error=empty");
			return;
		}

		User existingUser = userDAO.getUserByEmail(email);

		if (existingUser == null) {
			response.sendRedirect("dashboard.jsp");
			return;
		}

		existingUser.setFullName(fullName.trim());
		existingUser.setPhone(phone.trim());

		boolean updated = userDAO.updateUser(existingUser);

		if (updated) {
			response.sendRedirect("profile?success=updated");
		} else {
			response.sendRedirect("editProfile.jsp?error=failed");
		}
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("userEmail") == null) {
			response.sendRedirect("login.jsp");
			return;
		}

		String email = (String) session.getAttribute("userEmail");

		User user = userDAO.getUserByEmail(email);

		if (user != null) {

			request.setAttribute("user", user);

			request.getRequestDispatcher("editProfile.jsp").forward(request, response);

		} else {

			response.sendRedirect("dashboard.jsp");
		}
	}
}