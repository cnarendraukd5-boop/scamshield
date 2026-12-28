
package com.scamshield.model;

import java.sql.Timestamp;

public class ScamReport {

	private int reportId;
	private int userId;
	private String scamType;
	private String scamTitle;
	private String scamDescription;
	private String scamContact;
	private String evidenceUrl;
	private int statusId;
	private String statusName;
	private Timestamp reportedAt;

	// Default Constructor
	public ScamReport() {

	}

	// Parameterized Constructor
	public ScamReport(int userId, String scamType, String scamTitle, String scamDescription, String scamContact,
			String evidenceUrl) {

		this.userId = userId;
		this.scamType = scamType;
		this.scamTitle = scamTitle;
		this.scamDescription = scamDescription;
		this.scamContact = scamContact;
		this.evidenceUrl = evidenceUrl;
	}

	// Getter and Setter Methods

	public int getReportId() {
		return reportId;
	}

	public void setReportId(int reportId) {
		this.reportId = reportId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getScamType() {
		return scamType;
	}

	public void setScamType(String scamType) {
		this.scamType = scamType;
	}

	public String getScamTitle() {
		return scamTitle;
	}

	public void setScamTitle(String scamTitle) {
		this.scamTitle = scamTitle;
	}

	public String getScamDescription() {
		return scamDescription;
	}

	public void setScamDescription(String scamDescription) {
		this.scamDescription = scamDescription;
	}

	public String getScamContact() {
		return scamContact;
	}

	public void setScamContact(String scamContact) {
		this.scamContact = scamContact;
	}

	public String getEvidenceUrl() {
		return evidenceUrl;
	}

	public void setEvidenceUrl(String evidenceUrl) {
		this.evidenceUrl = evidenceUrl;
	}

	public int getStatusId() {
		return statusId;
	}

	public void setStatusId(int statusId) {
		this.statusId = statusId;
	}

	public String getStatusName() {
		return statusName;
	}

	public void setStatusName(String statusName) {
		this.statusName = statusName;
	}

	// Reported Date and Time Getter and Setter

	public Timestamp getReportedAt() {
		return reportedAt;
	}

	public void setReportedAt(Timestamp reportedAt) {
		this.reportedAt = reportedAt;
	}
}