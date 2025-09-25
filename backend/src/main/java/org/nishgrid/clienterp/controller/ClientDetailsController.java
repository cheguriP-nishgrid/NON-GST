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
        return service.save(details);
    }
}
