package com.scamshield.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.scamshield.model.User;
import com.scamshield.util.DBConnection;

public class AdminUserDAO {

	// Get All Registered Users
	public List<User> getAllUsers() {

		List<User> users = new ArrayList<>();

		String sql = "SELECT user_id, full_name, email, phone, account_status " + "FROM users ORDER BY user_id DESC";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				User user = new User();

				user.setUserId(rs.getInt("user_id"));
				user.setFullName(rs.getString("full_name"));
				user.setEmail(rs.getString("email"));
				user.setPhone(rs.getString("phone"));
				user.setAccountStatus(rs.getString("account_status"));

				users.add(user);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return users;
	}

	// Search Users
	public List<User> searchUsers(String keyword) {

		List<User> users = new ArrayList<>();

		String sql = "SELECT user_id, full_name, email, phone, account_status " + "FROM users "
				+ "WHERE full_name LIKE ? OR email LIKE ? " + "ORDER BY user_id DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, "%" + keyword + "%");
			ps.setString(2, "%" + keyword + "%");

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					User user = new User();

					user.setUserId(rs.getInt("user_id"));
					user.setFullName(rs.getString("full_name"));
					user.setEmail(rs.getString("email"));
					user.setPhone(rs.getString("phone"));
					user.setAccountStatus(rs.getString("account_status"));

					users.add(user);
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return users;
	}

	// Get User Details By ID
	public User getUserById(int userId) {

		User user = null;

		String sql = "SELECT user_id, full_name, email, phone, " + "account_status, created_at "
				+ "FROM users WHERE user_id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, userId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					user = new User();

					user.setUserId(rs.getInt("user_id"));
					user.setFullName(rs.getString("full_name"));
					user.setEmail(rs.getString("email"));
					user.setPhone(rs.getString("phone"));
					user.setAccountStatus(rs.getString("account_status"));
					user.setCreatedAt(rs.getTimestamp("created_at"));
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return user;
	}

	// Activate User
	public boolean activateUser(int userId) {

		String sql = "UPDATE users SET account_status = 'Active' "
				+ "WHERE user_id = ? AND account_status = 'Deactivated'";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, userId);

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	// Deactivate User
	public boolean deactivateUser(int userId) {

		String sql = "UPDATE users SET account_status = 'Deactivated' "
				+ "WHERE user_id = ? AND account_status = 'Active'";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, userId);

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}
}