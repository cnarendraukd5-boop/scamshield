package com.scamshield.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.scamshield.model.AdminActivityLog;
import com.scamshield.util.DBConnection;

public class AdminActivityLogDAO {

	// Save Admin Activity
	public boolean saveActivity(String adminEmail, String activity, String description) {

		String sql = "INSERT INTO admin_activity_logs " + "(admin_email, activity, description) " + "VALUES (?, ?, ?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, adminEmail);
			ps.setString(2, activity);
			ps.setString(3, description);

			return ps.executeUpdate() > 0;

		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	// Get All Admin Activities
	public List<AdminActivityLog> getAllActivities() throws Exception {

		List<AdminActivityLog> activities = new ArrayList<>();

		String sql = "SELECT * FROM admin_activity_logs " + "ORDER BY activity_time DESC";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				AdminActivityLog log = new AdminActivityLog();

				log.setActivityId(rs.getInt("activity_id"));
				log.setAdminEmail(rs.getString("admin_email"));
				log.setActivity(rs.getString("activity"));
				log.setDescription(rs.getString("description"));
				log.setActivityTime(rs.getTimestamp("activity_time"));

				activities.add(log);
			}
		}

		return activities;
	}
}