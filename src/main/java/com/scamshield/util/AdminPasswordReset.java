package com.scamshield.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.Scanner;

public class AdminPasswordReset {

	public static void main(String[] args) {

		Scanner sc = new Scanner(System.in);

		try {
			System.out.print("Enter New Admin Password: ");
			String newPassword = sc.nextLine();

			if (newPassword.length() < 8) {
				System.out.println("Password must contain at least 8 characters.");
				return;
			}

			String hashedPassword = PasswordUtil.hashPassword(newPassword);

			String sql = "UPDATE admins SET password_hash = ? WHERE email = ?";

			try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

				ps.setString(1, hashedPassword);
				ps.setString(2, "admin@example.com");

				int result = ps.executeUpdate();

				if (result > 0) {
					System.out.println("Admin Password Reset Successfully!");
				} else {
					System.out.println("Admin Account Not Found!");
				}
			}

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			sc.close();
		}
	}
}