package com.scamshield.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.scamshield.model.ScamReport;
import com.scamshield.util.DBConnection;

public class AdminReportDAO {

	public List<ScamReport> getAllReports() throws Exception {

		List<ScamReport> reports = new ArrayList<>();

		String sql = "SELECT sr.*, rs.status_name " + "FROM scam_reports sr " + "JOIN report_status rs "
				+ "ON sr.status_id = rs.status_id " + "ORDER BY sr.reported_at DESC";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {

				ScamReport report = new ScamReport();

				report.setReportId(rs.getInt("report_id"));
				report.setUserId(rs.getInt("user_id"));
				report.setScamType(rs.getString("scam_type"));
				report.setScamTitle(rs.getString("scam_title"));
				report.setScamDescription(rs.getString("scam_description"));
				report.setScamContact(rs.getString("scam_contact"));
				report.setEvidenceUrl(rs.getString("evidence_url"));
				report.setStatusId(rs.getInt("status_id"));
				report.setStatusName(rs.getString("status_name"));

				reports.add(report);
			}
		}

		return reports;
	}

	// Update Scam Report Status
	public boolean updateReportStatus(int reportId, int statusId) throws Exception {

		String sql = "UPDATE scam_reports " + "SET status_id = ? " + "WHERE report_id = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, statusId);
			ps.setInt(2, reportId);

			int rows = ps.executeUpdate();

			return rows > 0;
		}
	}

	// Get Total Scam Reports
	public int getTotalReports() throws Exception {

		String sql = "SELECT COUNT(*) FROM scam_reports";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}
		}

		return 0;
	}

	// Get Pending Reports
	public int getPendingReports() throws Exception {

		String sql = "SELECT COUNT(*) FROM scam_reports WHERE status_id = 1";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}
		}

		return 0;
	}

	// Get Approved Reports
	public int getApprovedReports() throws Exception {

		String sql = "SELECT COUNT(*) FROM scam_reports WHERE status_id = 2";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}
		}

		return 0;
	}

	// Get Rejected Reports
	public int getRejectedReports() throws Exception {

		String sql = "SELECT COUNT(*) FROM scam_reports WHERE status_id = 3";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}
		}

		return 0;
	}

	// Get Total Registered Users
	public int getTotalUsers() throws Exception {

		String sql = "SELECT COUNT(*) FROM users";

		try (Connection con = DBConnection.getConnection();
				PreparedStatement ps = con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			if (rs.next()) {
				return rs.getInt(1);
			}
		}

		return 0;
	}

	// Filter Scam Reports by Scam Type
	public List<ScamReport> getReportsByScamType(String scamType) throws Exception {

		List<ScamReport> reports = new ArrayList<>();

		String sql = "SELECT sr.*, rs.status_name " + "FROM scam_reports sr " + "JOIN report_status rs "
				+ "ON sr.status_id = rs.status_id " + "WHERE sr.scam_type = ? " + "ORDER BY sr.reported_at DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, scamType);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					ScamReport report = new ScamReport();

					report.setReportId(rs.getInt("report_id"));
					report.setUserId(rs.getInt("user_id"));
					report.setScamType(rs.getString("scam_type"));
					report.setScamTitle(rs.getString("scam_title"));
					report.setScamDescription(rs.getString("scam_description"));
					report.setScamContact(rs.getString("scam_contact"));
					report.setEvidenceUrl(rs.getString("evidence_url"));
					report.setStatusId(rs.getInt("status_id"));
					report.setStatusName(rs.getString("status_name"));

					reports.add(report);
				}
			}
		}

		return reports;
	}

	// Search Scam Reports by Title
	public List<ScamReport> searchReports(String searchText) throws Exception {

		List<ScamReport> reports = new ArrayList<>();

		String sql = "SELECT sr.*, rs.status_name " + "FROM scam_reports sr " + "JOIN report_status rs "
				+ "ON sr.status_id = rs.status_id " + "WHERE sr.scam_title LIKE ? " + "ORDER BY sr.reported_at DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, "%" + searchText + "%");

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					ScamReport report = new ScamReport();

					report.setReportId(rs.getInt("report_id"));
					report.setUserId(rs.getInt("user_id"));
					report.setScamType(rs.getString("scam_type"));
					report.setScamTitle(rs.getString("scam_title"));
					report.setScamDescription(rs.getString("scam_description"));
					report.setScamContact(rs.getString("scam_contact"));
					report.setEvidenceUrl(rs.getString("evidence_url"));
					report.setStatusId(rs.getInt("status_id"));
					report.setStatusName(rs.getString("status_name"));

					reports.add(report);
				}
			}
		}

		return reports;
	}

	public List<ScamReport> getReportsByStatus(int statusId) throws Exception {

		List<ScamReport> reports = new ArrayList<>();

		String sql = "SELECT sr.*, rs.status_name " + "FROM scam_reports sr " + "JOIN report_status rs "
				+ "ON sr.status_id = rs.status_id " + "WHERE sr.status_id = ? " + "ORDER BY sr.reported_at DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, statusId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					ScamReport report = new ScamReport();

					report.setReportId(rs.getInt("report_id"));
					report.setUserId(rs.getInt("user_id"));
					report.setScamType(rs.getString("scam_type"));
					report.setScamTitle(rs.getString("scam_title"));
					report.setScamDescription(rs.getString("scam_description"));
					report.setScamContact(rs.getString("scam_contact"));
					report.setEvidenceUrl(rs.getString("evidence_url"));
					report.setStatusId(rs.getInt("status_id"));
					report.setStatusName(rs.getString("status_name"));

					reports.add(report);
				}
			}
		}

		return reports;
	}

}