package org.nishgrid.clienterp.controller;

import org.nishgrid.clienterp.dto.SaleRequestDTO;
import org.nishgrid.clienterp.dto.SaleUpdateDTO;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.nishgrid.clienterp.service.SaleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/sales")
@CrossOrigin(origins = "*")
public class SaleController {

    @Autowired
    private SaleService saleService;
@Autowired
private SalesInvoiceRepository SalesInvoiceRepository;
    @PostMapping
    public ResponseEntity<String> saveFullSale(@RequestBody SaleRequestDTO saleRequest) {
        try {
            saleService.saveFullSale(saleRequest);
            return ResponseEntity.ok("Sale saved successfully.");
        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(500).body("Error saving sale: " + e.getMessage());
        }
    }
    @GetMapping
    public List<SalesInvoice> getAllInvoices() {
        return SalesInvoiceRepository.findAll();
    }
    @PutMapping("/{id}")
    public ResponseEntity<SalesInvoice> updateSale(
            @PathVariable("id") Long id,
            @RequestBody SaleUpdateDTO updateDto) {
        SalesInvoice updatedInvoice = saleService.updateSale(id, updateDto);
        return ResponseEntity.ok(updatedInvoice);
    }
}
