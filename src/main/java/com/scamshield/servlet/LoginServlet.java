package com.scamshield.servlet;

import java.io.IOException;

import com.scamshield.dao.UserDAO;
import com.scamshield.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private UserDAO userDAO;

	@Override
	public void init() {
		userDAO = new UserDAO();
	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		response.setContentType("text/html;charset=UTF-8");

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		try {

			boolean validUser = userDAO.validateUser(email, password);

			if (validUser) {

				HttpSession session = request.getSession();
				session.setAttribute("userEmail", email);

				response.sendRedirect("dashboard");

			} else {

				response.sendRedirect("login.jsp?error=invalid");
			}

		} catch (Exception e) {
			e.printStackTrace();
			throw new ServletException("Login failed", e);
		}
	}
}