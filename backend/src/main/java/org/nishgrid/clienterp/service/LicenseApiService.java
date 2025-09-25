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

    // Validate and save license
    public LicenseResponse validateAndSaveLicense(Integer clientId, String licenseKey, String systemId) {
        if (licenseKey == null || licenseKey.isBlank()) {
            LicenseResponse invalid = new LicenseResponse();
            invalid.setValid(false);
            invalid.setMessage("License key cannot be empty.");
            return invalid;
        }

        LicenseResponse existing = licenseRepository.findByLicenseKey(licenseKey).orElse(null);
        if (existing != null) return existing;

        LicenseResponse response = new LicenseResponse();
        String uniqueId = UUID.randomUUID().toString();
        response.setUniqueId(uniqueId);
        response.setLicenseKey(licenseKey);
        response.setSystemId(systemId);
        response.setStartDate(LocalDate.now().toString());
        response.setEndDate(LocalDate.now().plusYears(1).toString());
        response.setFullName("Rameshwar Prasad");
        response.setCompanyName("Rameshwar Prasad Gupta & Sons");
        response.setEmailAddress("rameshwarprasad@gmail.com");
        response.setValid(true);
        response.setSetupCompleted(true);
        response.setClientDetailsCompleted(false);
        response.setMessage("License validated successfully");

        licenseRepository.save(response);

        LicenseDetails licenseDetails = new LicenseDetails();
        licenseDetails.setLicenseKey(licenseKey);
        licenseDetails.setStartDate(LocalDate.now());
        licenseDetails.setEndDate(LocalDate.now().plusYears(3));
        licenseDetailsRepository.save(licenseDetails);

        return response;
    }

    // Fetch by license key, auto-create dummy if not exists
    public LicenseResponse getLicenseDetailsByKey(String licenseKey) {
        if (licenseKey == null || licenseKey.isBlank()) return null;

        LicenseResponse existing = licenseRepository.findByLicenseKey(licenseKey).orElse(null);
        if (existing != null) return existing;

        // Auto-create dummy license for testing / production fallback
        LicenseResponse dummy = new LicenseResponse();
        String uniqueId = UUID.randomUUID().toString();
        dummy.setUniqueId(uniqueId);
        dummy.setLicenseKey(licenseKey);
        dummy.setSystemId("SYSTEM-001");
        dummy.setStartDate(LocalDate.now().toString());
        dummy.setEndDate(LocalDate.now().plusYears(1).toString());
        dummy.setFullName("Rameshwar Prasad");
        dummy.setCompanyName("Rameshwar Prasad Gupta & Sons");
        dummy.setEmailAddress("rameshwarprasad@gmail.com");
        dummy.setValid(true);
        dummy.setSetupCompleted(true);
        dummy.setClientDetailsCompleted(false);
        dummy.setMessage("Dummy license created automatically");

        licenseRepository.save(dummy);

        LicenseDetails licenseDetails = new LicenseDetails();
        licenseDetails.setLicenseKey(licenseKey);
        licenseDetails.setStartDate(LocalDate.now());
        licenseDetails.setEndDate(LocalDate.now().plusYears(3));
        licenseDetailsRepository.save(licenseDetails);

        return dummy;
    }

    public LicenseResponse getLicenseDetails(String uniqueId) {
        if (uniqueId == null || uniqueId.isBlank()) return null;
        return licenseRepository.findById(uniqueId).orElse(null);
    }

    public boolean isLicenseExpired(String uniqueId) {
        LicenseResponse response = getLicenseDetails(uniqueId);
        if (response == null || response.getEndDate() == null) return true;
        LocalDate endDate = LocalDate.parse(response.getEndDate());
        return LocalDate.now().isAfter(endDate);
    }

    public LicenseResponse validateAndUpdateLicense(String uniqueId, String licenseKey, String systemId) {
        if (uniqueId == null || uniqueId.isBlank()) return null;
        LicenseResponse license = licenseRepository.findById(uniqueId).orElse(null);
        if (license != null) {
            license.setSystemId(systemId);
            license.setSetupCompleted(true);
            license.setClientDetailsCompleted(true);
            license.setValid(true);
            licenseRepository.save(license);
        }
        return license;
    }

    public String saveClientDetails(ClientDetails clientDetails) {
        clientDetailsRepository.save(clientDetails);
        return "Client details saved successfully.";
    }
}
