package org.nishgrid.clienterp.controller;

import org.nishgrid.clienterp.model.ClientDetails;
import org.nishgrid.clienterp.model.LicenseRequest;
import org.nishgrid.clienterp.model.LicenseResponse;
import org.nishgrid.clienterp.service.LicenseApiService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;

@RestController
@RequestMapping("/api/license")
@CrossOrigin(origins = "*")
public class LicenseController {

    @Autowired
    private LicenseApiService licenseApiService;

    @PostMapping("/validate")
    public ResponseEntity<LicenseResponse> validate(@RequestBody LicenseRequest request) {
        if (!"vmi2707586".equals(request.getSystemId())) {
            LicenseResponse invalid = new LicenseResponse();
            invalid.setValid(false);
            invalid.setMessage("Invalid system ID.");
            return ResponseEntity.ok(invalid);
        }

        LicenseResponse response = licenseApiService.validateAndSaveLicense(request.getClientId(), request.getLicenseKey());

        if (response.isValid()) {
            response.setMessage("License valid. Redirect to client form.");
            response.setRedirectUrl("/client-form"); // Change to actual frontend URL
        }

        return ResponseEntity.ok(response);
    }

    @PostMapping("/update")
    public ResponseEntity<LicenseResponse> updateLicense(@RequestBody LicenseResponse updatedLicense) {
        LicenseResponse response = licenseApiService.validateAndUpdateLicense(
                updatedLicense.getUniqueId(),
                updatedLicense.getLicenseKey(),
                updatedLicense.getSystemId()
        );

        return response != null ? ResponseEntity.ok(response) : ResponseEntity.notFound().build();
    }
    @GetMapping("/prefill")
    public ResponseEntity<LicenseResponse> prefillLicenseData(@RequestParam("licenseKey") String licenseKey) {
        LicenseResponse response = licenseApiService.getLicenseDetailsByKey(licenseKey);
        return response != null ? ResponseEntity.ok(response) : ResponseEntity.notFound().build();
    }

    @GetMapping("/details")
    public ResponseEntity<LicenseResponse> getLicense(@RequestParam String uniqueId) {
        LicenseResponse response = licenseApiService.getLicenseDetails(uniqueId);
        return response != null ? ResponseEntity.ok(response) : ResponseEntity.notFound().build();
    }

    @GetMapping("/expired")
    public boolean isExpired(@RequestParam String uniqueId) {
        return licenseApiService.isLicenseExpired(uniqueId);
    }

    // ✅ NEW: Save client details form
    @PostMapping("/client/save")
    public ResponseEntity<String> saveClientForm(@RequestBody @Valid ClientDetails clientDetails) {
        String result = licenseApiService.saveClientDetails(clientDetails);
        return ResponseEntity.ok(result);
    }
}
