
package com.scamshield.servlet;

import java.io.IOException;
import java.security.GeneralSecurityException;

import com.scamshield.dao.UserDAO;
import com.scamshield.model.User;
import com.scamshield.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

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

		String fullName = request.getParameter("fullName");
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String phone = request.getParameter("phone");

		try {

			// Empty Field Validation
			if (fullName == null || fullName.trim().isEmpty() || email == null || email.trim().isEmpty()
					|| password == null || password.isEmpty() || phone == null || phone.trim().isEmpty()) {

				response.sendRedirect("register.jsp?error=empty");
				return;
			}

			email = email.trim();

			// Duplicate Email Validation
			if (userDAO.emailExists(email)) {

				response.sendRedirect("register.jsp?error=duplicate");
				return;
			}

			// Password Hashing
			String hashedPassword = PasswordUtil.hashPassword(password);

			User user = new User(fullName.trim(), email, hashedPassword, phone.trim());

			// Register User
			boolean registered = userDAO.registerUser(user);

			if (registered) {

				response.sendRedirect("register.jsp?success=true");

			} else {

				response.sendRedirect("register.jsp?error=failed");
			}

		} catch (GeneralSecurityException e) {

			throw new ServletException("Password hashing failed", e);

		} catch (Exception e) {

			throw new ServletException("Registration failed", e);
		}
	}
}