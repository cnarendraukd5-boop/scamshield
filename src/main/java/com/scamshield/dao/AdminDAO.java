package com.scamshield.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.scamshield.util.DBConnection;
import com.scamshield.util.PasswordUtil;

public class AdminDAO {

	public boolean validateAdmin(String email, String password) throws Exception {

		String sql = "SELECT password_hash FROM admins WHERE email = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					String storedHash = rs.getString("password_hash");

					return PasswordUtil.verifyPassword(password, storedHash);
				}
			}
		}

		return false;
	}
}