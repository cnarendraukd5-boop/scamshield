
package com.scamshield.dao;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.scamshield.model.ScamReport;
import com.scamshield.util.DBConnection;

public class ScamReportDAO {

	// Submit Scam Report
	public boolean submitReport(ScamReport report, String userEmail) {

		String sql = "INSERT INTO scam_reports " + "(user_id, scam_type, scam_title, scam_description, "
				+ "scam_contact, evidence_url, status_id) " + "SELECT u.user_id, ?, ?, ?, ?, ?, rs.status_id "
				+ "FROM users u CROSS JOIN report_status rs " + "WHERE u.email = ? AND rs.status_name = 'Pending'";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, report.getScamType());
			ps.setString(2, report.getScamTitle());
			ps.setString(3, report.getScamDescription());
			ps.setString(4, report.getScamContact());
			ps.setString(5, report.getEvidenceUrl());
			ps.setString(6, userEmail);

			int rows = ps.executeUpdate();

			return rows > 0;

		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}

	// Get Reports By User Email
	public List<ScamReport> getReportsByUserEmail(String userEmail) throws Exception {

		List<ScamReport> reports = new ArrayList<>();

		String sql = "SELECT sr.*, rs.status_name " + "FROM scam_reports sr "
				+ "JOIN users u ON sr.user_id = u.user_id " + "JOIN report_status rs ON sr.status_id = rs.status_id "
				+ "WHERE u.email = ? " + "ORDER BY sr.reported_at DESC";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, userEmail);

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

					// Get Reported Date and Time
					report.setReportedAt(rs.getTimestamp("reported_at"));

					reports.add(report);
				}
			}
		}

		return reports;
	}

	// Get Individual Report Details By Report ID and User Email
	public ScamReport getReportByIdAndEmail(int reportId, String userEmail) throws Exception {

		ScamReport report = null;

		String sql = "SELECT sr.*, rs.status_name " + "FROM scam_reports sr "
				+ "JOIN users u ON sr.user_id = u.user_id " + "JOIN report_status rs ON sr.status_id = rs.status_id "
				+ "WHERE sr.report_id = ? AND u.email = ?";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, reportId);
			ps.setString(2, userEmail);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					report = new ScamReport();

					report.setReportId(rs.getInt("report_id"));
					report.setUserId(rs.getInt("user_id"));
					report.setScamType(rs.getString("scam_type"));
					report.setScamTitle(rs.getString("scam_title"));
					report.setScamDescription(rs.getString("scam_description"));
					report.setScamContact(rs.getString("scam_contact"));
					report.setEvidenceUrl(rs.getString("evidence_url"));
					report.setStatusId(rs.getInt("status_id"));
					report.setStatusName(rs.getString("status_name"));

					// Get Reported Date and Time
					report.setReportedAt(rs.getTimestamp("reported_at"));
				}
			}
		}

		return report;
	}

	// Get Report Statistics By User Email
	public int[] getReportCountsByUserEmail(String userEmail) throws Exception {

		int[] counts = new int[4];

		String sql = "SELECT " + "COUNT(sr.report_id) AS total_reports, "
				+ "COALESCE(SUM(CASE WHEN rs.status_name = 'Pending' THEN 1 ELSE 0 END), 0) AS pending_reports, "
				+ "COALESCE(SUM(CASE WHEN rs.status_name = 'Approved' THEN 1 ELSE 0 END), 0) AS approved_reports, "
				+ "COALESCE(SUM(CASE WHEN rs.status_name = 'Rejected' THEN 1 ELSE 0 END), 0) AS rejected_reports "
				+ "FROM users u " + "LEFT JOIN scam_reports sr ON u.user_id = sr.user_id "
				+ "LEFT JOIN report_status rs ON sr.status_id = rs.status_id " + "WHERE u.email = ? "
				+ "GROUP BY u.user_id";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, userEmail);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {
					counts[0] = rs.getInt("total_reports");
					counts[1] = rs.getInt("pending_reports");
					counts[2] = rs.getInt("approved_reports");
					counts[3] = rs.getInt("rejected_reports");
				}
			}
		}

		return counts;
	}
}