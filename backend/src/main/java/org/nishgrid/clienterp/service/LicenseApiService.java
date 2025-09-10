package org.nishgrid.clienterp.service;

import org.nishgrid.clienterp.model.ClientDetails;
import org.nishgrid.clienterp.model.LicenseDetails;
import org.nishgrid.clienterp.model.LicenseResponse;
import org.nishgrid.clienterp.repository.ClientDetailsRepository;
import org.nishgrid.clienterp.repository.LicenseDetailsRepository;
import org.nishgrid.clienterp.repository.LicenseRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.UUID;

@Service
public class LicenseApiService {

    @Autowired
    private LicenseRepository licenseRepository;

    @Autowired
    private LicenseDetailsRepository licenseDetailsRepository;

    @Autowired
    private ClientDetailsRepository clientDetailsRepository;

    private static final String DUMMY_LICENSE_KEY = "DUMMY-1234-VALID";

    public LicenseResponse validateAndSaveLicense(Integer clientId, String licenseKey) {
        LicenseResponse response = new LicenseResponse();

        if (licenseKey == null || !DUMMY_LICENSE_KEY.equalsIgnoreCase(licenseKey)) {
            response.setValid(false);
            response.setMessage("Invalid license key.");
            return response;
        }

        String uniqueId = UUID.randomUUID().toString();
        String fullName = "John Doe";
        String companyName = "NishGrid Pvt Ltd";
        String emailAddress = "john.doe@nishgrid.com";

        response.setUniqueId(uniqueId);
        response.setLicenseKey(licenseKey);
        response.setStartDate("2024-08-01");
        response.setEndDate("2027-08-01");
        response.setFullName(fullName);
        response.setCompanyName(companyName);
        response.setEmailAddress(emailAddress);
        response.setValid(true);
        response.setSetupCompleted(false);
        response.setClientDetailsCompleted(false);
        response.setMessage("License validated successfully");

        // Save license response
        licenseRepository.save(response);

        // Save license details (but not client)
        LicenseDetails licenseDetails = new LicenseDetails();
        licenseDetails.setLicenseKey(licenseKey);
        licenseDetails.setStartDate(LocalDate.of(2024, 8, 1));
        licenseDetails.setEndDate(LocalDate.of(2025, 8, 1));
        licenseDetailsRepository.save(licenseDetails);

        return response;
    }
    public LicenseResponse getLicenseDetailsByKey(String licenseKey) {
        return licenseRepository.findByLicenseKey(licenseKey).orElse(null);
    }

    public LicenseResponse getLicenseDetails(String uniqueId) {
        if (uniqueId == null || uniqueId.isBlank()) return null;
        return licenseRepository.findById(uniqueId).orElse(null);
    }

    public boolean isLicenseExpired(String uniqueId) {
        if (uniqueId == null || uniqueId.isBlank()) return true;
        LicenseResponse response = licenseRepository.findById(uniqueId).orElse(null);
        if (response == null || response.getEndDate() == null) return true;

        LocalDate endDate = LocalDate.parse(response.getEndDate());
        return LocalDate.now().isAfter(endDate);
    }

    public LicenseResponse validateAndUpdateLicense(String uniqueId, String licenseKey, String systemId) {
        if (uniqueId == null || uniqueId.isBlank()) return null;

        LicenseResponse license = licenseRepository.findById(uniqueId).orElse(null);
        if (license != null && DUMMY_LICENSE_KEY.equalsIgnoreCase(licenseKey)) {
            license.setSystemId(systemId);
            license.setSetupCompleted(true);
            license.setClientDetailsCompleted(true);
            license.setValid(true);
            licenseRepository.save(license);
        }
        return license;
    }

    // ✅ Save client form data
    public String saveClientDetails(ClientDetails clientDetails) {
        clientDetailsRepository.save(clientDetails);
        return "Client details saved successfully.";
    }
}
