package org.nishgrid.clienterp.util;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import org.nishgrid.clienterp.model.LicenseResponse;

import java.io.*;
import java.nio.file.*;

public class ConfigManager {
    private static final String CONFIG_PATH = "config.json";
    private ConfigData config = new ConfigData();
    private final Gson gson = new GsonBuilder().setPrettyPrinting().create();

    public ConfigManager() {
        load();
    }

    private void load() {
        try {
            Path path = Paths.get(CONFIG_PATH);
            if (Files.exists(path)) {
                String json = new String(Files.readAllBytes(path));
                config = gson.fromJson(json, ConfigData.class);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void save() {
        try (Writer writer = new FileWriter(CONFIG_PATH)) {
            gson.toJson(config, writer);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public boolean isSetupCompleted() {
        return config.setupCompleted;
    }

    public boolean isClientDetailsCompleted() {
        return config.clientDetailsCompleted;
    }

    public void saveClientDetails(boolean completed) {
        config.clientDetailsCompleted = completed;
        save();
    }

    public void markSetupCompleted(boolean completed) {
        config.setupCompleted = completed;
        save();
    }

    public boolean isLicenseExpired() {
        try {
            return java.time.LocalDate.now().isAfter(
                    java.time.LocalDate.parse(config.endDate)
            );
        } catch (Exception e) {
            return true;
        }
    }

    public String getSystemId() {
        return config.systemId;
    }

    public void saveLicenseDetails(LicenseResponse response, String systemId, boolean setupCompleted) {
        config.uniqueId = response.getUniqueId();
        config.licenseKey = response.getLicenseKey();
        config.fullName = response.getFullName();
        config.companyName = response.getCompanyName();
        config.emailAddress = response.getEmailAddress();
        config.startDate = response.getStartDate();
        config.endDate = response.getEndDate();
        config.systemId = systemId;
        config.setupCompleted = setupCompleted;
        save();
    }

    // Use this version if you want to preserve setupCompleted and systemId
    public void saveLicenseDetails(LicenseResponse response) {
        config.uniqueId = response.getUniqueId();
        config.licenseKey = response.getLicenseKey();
        config.fullName = response.getFullName();
        config.companyName = response.getCompanyName();
        config.emailAddress = response.getEmailAddress();
        config.startDate = response.getStartDate();
        config.endDate = response.getEndDate();
        save();
    }

    public LicenseResponse getSavedLicenseDetails() {
        LicenseResponse response = new LicenseResponse();
        response.setLicenseKey(config.licenseKey);
        response.setFullName(config.fullName);
        response.setCompanyName(config.companyName);
        response.setEmailAddress(config.emailAddress);
        response.setUniqueId(config.uniqueId);
        response.setStartDate(config.startDate);
        response.setEndDate(config.endDate);
        response.setSystemId(config.systemId);
        return response;
    }
}
