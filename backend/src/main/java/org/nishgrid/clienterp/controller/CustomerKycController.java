package org.nishgrid.clienterp.controller;

import org.nishgrid.clienterp.dto.CustomerKycDTO;
import org.nishgrid.clienterp.model.CustomerKyc;
import org.nishgrid.clienterp.service.CustomerKycService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/kyc")
public class CustomerKycController {

    @Autowired
    private CustomerKycService kycService;

    @GetMapping
    public List<CustomerKycDTO> getAllKyc() {
        return kycService.getAllKycRecords().stream().map(this::convertToDto).collect(Collectors.toList());
    }

    @PostMapping("/{customerId}")
    public ResponseEntity<CustomerKycDTO> createKyc(@PathVariable("customerId") Long customerId, @RequestBody CustomerKycDTO dto) {
        CustomerKyc createdKyc = kycService.createKyc(customerId, dto);
        return new ResponseEntity<>(convertToDto(createdKyc), HttpStatus.CREATED);
    }

    // New endpoint to update a KYC record
    @PutMapping("/{customerId}")
    public ResponseEntity<CustomerKycDTO> updateKyc(@PathVariable("customerId") Long customerId, @RequestBody CustomerKycDTO dto) {
        CustomerKyc updatedKyc = kycService.updateKyc(customerId, dto);
        return ResponseEntity.ok(convertToDto(updatedKyc));
    }

    // New endpoint to delete a KYC record
    @DeleteMapping("/{customerId}")
    public ResponseEntity<Void> deleteKyc(@PathVariable("customerId") Long customerId) {
        kycService.deleteKyc(customerId);
        return ResponseEntity.noContent().build();
    }

    private CustomerKycDTO convertToDto(CustomerKyc kyc) {
        CustomerKycDTO dto = new CustomerKycDTO();
        dto.setKycId(kyc.getKycId());
        dto.setCustomerId(kyc.getCustomer().getCustomerId());
        dto.setPanNumber(kyc.getPanNumber());
        dto.setAadhaarNumber(kyc.getAadhaarNumber());
        dto.setPhotoPath(kyc.getPhotoPath());
        dto.setVerifiedBy(kyc.getVerifiedBy());
        dto.setVerifiedOn(kyc.getVerifiedOn());
        dto.setRemarks(kyc.getRemarks());
        return dto;
    }
}