package org.nishgrid.clienterp.controller;

import org.nishgrid.clienterp.dto.GiftVoucherCreateDTO;
import org.nishgrid.clienterp.dto.GiftVoucherCreateDTO; // Import the correct DTO
import org.nishgrid.clienterp.model.GiftVoucher;
import org.nishgrid.clienterp.service.GiftVoucherService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/vouchers")
public class GiftVoucherController {

    @Autowired
    private GiftVoucherService voucherService;

    @GetMapping
    public List<GiftVoucherCreateDTO> getAllVouchers() { // Use GiftVoucherDTO
        return voucherService.getAllVouchers().stream().map(this::convertToDto).collect(Collectors.toList());
    }

    @PostMapping
    public ResponseEntity<GiftVoucherCreateDTO> createVoucher(@RequestBody GiftVoucherCreateDTO createDto) { // Use GiftVoucherDTO
        GiftVoucher createdVoucher = voucherService.createVoucher(createDto);
        return new ResponseEntity<>(convertToDto(createdVoucher), HttpStatus.CREATED);
    }

    @PutMapping("/{id}/status")
    public ResponseEntity<GiftVoucherCreateDTO> updateStatus(
            @PathVariable("id") Long id, // Add explicit name
            @RequestBody String status) {
        GiftVoucher updatedVoucher = voucherService.updateVoucherStatus(id, status);
        return ResponseEntity.ok(convertToDto(updatedVoucher));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteVoucher(@PathVariable("id") Long id) { // Add explicit name
        voucherService.deleteVoucher(id);
        return ResponseEntity.noContent().build();
    }

    // This method now correctly creates and returns the full GiftVoucherDTO
    private GiftVoucherCreateDTO convertToDto(GiftVoucher voucher) {
        GiftVoucherCreateDTO dto = new GiftVoucherCreateDTO();
        dto.setId(voucher.getId());
        dto.setVoucherCode(voucher.getVoucherCode());
        dto.setValue(voucher.getValue());
        dto.setUsedStatus(voucher.getUsedStatus());
        if (voucher.getCustomer() != null) {
            dto.setCustomerId(voucher.getCustomer().getCustomerId());
            dto.setCustomerName(voucher.getCustomer().getName());
        }
        return dto;
    }
}