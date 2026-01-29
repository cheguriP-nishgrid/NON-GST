package org.nishgrid.clienterp.controller;

import lombok.RequiredArgsConstructor;
import org.nishgrid.clienterp.model.ClientDetails;
import org.nishgrid.clienterp.model.LicenseResponse;
import org.nishgrid.clienterp.repository.LicenseDetailsRepository;
import org.nishgrid.clienterp.service.ClientDetailsService;
import org.nishgrid.clienterp.service.LicenseApiService;
import org.nishgrid.clienterp.util.SystemInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/clients")
@RequiredArgsConstructor
@CrossOrigin
public class ClientDetailsController {

    @Autowired
    private final LicenseDetailsRepository licenseDetailsRepository;

    @Autowired
    private final LicenseApiService licenseApiService;

    private final ClientDetailsService service;

    @GetMapping("/my-details")
    public ResponseEntity<ClientDetails> getMyClientDetailsForDashboard() {
        Optional<ClientDetails> client = service.getMyClientDetails();
        return client.map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.status(404).build());
    }

    @PostMapping("/validate-license")
    public ResponseEntity<LicenseResponse> validateLicense(
            @RequestParam Integer clientId,
            @RequestParam String licenseKey) {

        String systemId = SystemInfo.getSystemId();

        LicenseResponse response = licenseApiService.validateAndSaveLicense(
                clientId,
                licenseKey,
                systemId
        );

        return ResponseEntity.ok(response);
    }

    @PostMapping
    public ClientDetails saveClient(@RequestBody ClientDetails details) {
        String licenseKey = details.getLicenseDetails() != null ? details.getLicenseDetails().getLicenseKey() : null;

        // CRITICAL FIX: Prevent duplicate insertion by detaching LicenseDetails before cascade save
        details.setLicenseDetails(null);

        // 1. Save the new client record (gets new client_details_form.id)
        ClientDetails savedClient = service.save(details);

        // 2. Manually link the existing license record to the new client_id
        if (licenseKey != null && !licenseKey.isBlank()) {
            licenseApiService.linkLicenseToClient(savedClient, licenseKey); // This performs the UPDATE
        }

        return savedClient;
    }

    @GetMapping
    public List<ClientDetails> getAllClients() {
        return service.getAllClients();
    }

    @GetMapping("/{id}")
    public ResponseEntity<ClientDetails> getClientById(@PathVariable("id") Integer id) {
        Optional<ClientDetails> client = service.getClientById(id);
        return client.map(ResponseEntity::ok)
                .orElseGet(() -> ResponseEntity.notFound().build());
    }

    @GetMapping("/by-license/{licenseKey}")
    public ResponseEntity<ClientDetails> getClientByLicenseKey(@PathVariable("licenseKey") String licenseKey) {
        return licenseDetailsRepository.findByLicenseKey(licenseKey)
                .map(license -> ResponseEntity.ok(license.getClient()))
                .orElseGet(() -> ResponseEntity.notFound().build());
    }
}