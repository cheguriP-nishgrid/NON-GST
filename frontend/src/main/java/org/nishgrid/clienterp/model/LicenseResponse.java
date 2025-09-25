package org.nishgrid.clienterp.model;

import java.text.SimpleDateFormat;
import java.util.Date;

public class LicenseResponse {

    private String systemId;
    private boolean valid;
    private String licenseKey;
    private String startDate;
    private String endDate;
    private String fullName;
    private String companyName;
    private String emailAddress;
    private String uniqueId;
    private boolean setupCompleted;
    private boolean clientDetailsCompleted;

    // Getters and Setters

    public String getSystemId() {
        return systemId;
    }

    public void setSystemId(String systemId) {
        this.systemId = systemId;
    }

    public boolean isValid() {
        return valid;
    }

    public void setValid(boolean valid) {
        this.valid = valid;
    }

    public String getLicenseKey() {
        return licenseKey;
    }

    public void setLicenseKey(String licenseKey) {
        this.licenseKey = licenseKey;
    }

    public String getStartDate() {
        return startDate;
    }

    public void setStartDate(String startDate) {
        this.startDate = startDate;
    }

    public String getEndDate() {
        return endDate;
    }

    public void setEndDate(String endDate) {
        this.endDate = endDate;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getCompanyName() {
        return companyName;
    }

    public void setCompanyName(String companyName) {
        this.companyName = companyName;
    }

    public String getEmailAddress() {
        return emailAddress;
    }

    public void setEmailAddress(String emailAddress) {
        this.emailAddress = emailAddress;
    }

    public String getUniqueId() {
        return uniqueId;
    }

    public void setUniqueId(String uniqueId) {
        this.uniqueId = uniqueId;
    }

    public boolean isSetupCompleted() {
        return setupCompleted;
    }

    public void setSetupCompleted(boolean setupCompleted) {
        this.setupCompleted = setupCompleted;
    }

    public boolean isClientDetailsCompleted() {
        return clientDetailsCompleted;
    }

    public void setClientDetailsCompleted(boolean clientDetailsCompleted) {
        this.clientDetailsCompleted = clientDetailsCompleted;
    }

    // Check if the license is expired
    public boolean isExpired() {
        try {
            if (endDate == null || endDate.isBlank()) return true;
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date end = sdf.parse(endDate);
            Date today = new Date();
            return today.after(end);
        } catch (Exception e) {
            e.printStackTrace();
            return true; // Assume expired on parse error
        }
    }
}
