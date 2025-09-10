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

    // New method to check if the license is expired
    public boolean isExpired() {
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date end = sdf.parse(endDate);
            Date today = new Date();

            return today.after(end); // License is expired if today is after the end date
        } catch (Exception e) {
            e.printStackTrace();
            return false; // If there's an error parsing the date, assume it's not expired
        }
    }
}
