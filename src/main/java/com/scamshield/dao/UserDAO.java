
package com.scamshield.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.scamshield.model.User;
import com.scamshield.util.DBConnection;
import com.scamshield.util.PasswordUtil;

public class UserDAO {

	// User Registration
	public boolean registerUser(User user) {

		String sql = "INSERT INTO users " + "(full_name, email, password_hash, phone) " + "VALUES (?, ?, ?, ?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, user.getFullName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			ps.setString(4, user.getPhone());

			int rows = ps.executeUpdate();

			return rows > 0;

		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	// Check Whether Email Already Exists
	public boolean emailExists(String email) throws Exception {

		String sql = "SELECT user_id FROM users WHERE email = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			try (ResultSet rs = ps.executeQuery()) {

				return rs.next();
			}
		}
	}

	// User Login Validation
	public boolean validateUser(String email, String password) throws Exception {

		String sql = "SELECT password_hash, account_status " + "FROM users WHERE email = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					String storedHash = rs.getString("password_hash");
					String accountStatus = rs.getString("account_status");

					// Check Account Status
					if (!"Active".equalsIgnoreCase(accountStatus)) {
						return false;
					}

					// Verify Password
					return PasswordUtil.verifyPassword(password, storedHash);
				}
			}
		}

		return false;
	}

	// Get User Details By Email
	public User getUserByEmail(String email) {

		User user = null;

		String sql = "SELECT user_id, full_name, email, phone " + "FROM users WHERE email = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					user = new User(rs.getString("full_name"), rs.getString("email"), null, rs.getString("phone"));

					user.setUserId(rs.getInt("user_id"));
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return user;
	}

	// Update User Profile
	public boolean updateUser(User user) {

		String sql = "UPDATE users SET full_name = ?, phone = ? " + "WHERE user_id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, user.getFullName());
			ps.setString(2, user.getPhone());
			ps.setInt(3, user.getUserId());

			int rows = ps.executeUpdate();

			return rows > 0;

		} catch (Exception e) {

			e.printStackTrace();
			return false;
		}
	}

	// Change User Password
	public boolean changePassword(String email, String currentPassword, String newPassword) throws Exception {

		String selectSql = "SELECT password_hash FROM users WHERE email = ?";

		String updateSql = "UPDATE users SET password_hash = ? WHERE email = ?";

		try (Connection con = DBConnection.getConnection()) {

			// Verify Current Password
			String storedHash = null;

			try (PreparedStatement ps = con.prepareStatement(selectSql)) {

				ps.setString(1, email);

				try (ResultSet rs = ps.executeQuery()) {

					if (rs.next()) {
						storedHash = rs.getString("password_hash");
					}
				}
			}

			if (storedHash == null) {
				return false;
			}

			boolean validPassword = PasswordUtil.verifyPassword(currentPassword, storedHash);

			if (!validPassword) {
				return false;
			}

			// Hash New Password
			String newHashedPassword = PasswordUtil.hashPassword(newPassword);

			// Update Password in Database
			try (PreparedStatement ps = con.prepareStatement(updateSql)) {

				ps.setString(1, newHashedPassword);
				ps.setString(2, email);

				int rows = ps.executeUpdate();

				return rows > 0;
			}
		}
	}
}