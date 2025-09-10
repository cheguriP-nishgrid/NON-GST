package org.nishgrid.clienterp.controller;

import org.nishgrid.clienterp.dto.InvoiceRowDTO;
import org.nishgrid.clienterp.dto.PaymentRequestDTO;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.service.InvoicePrintService;
import org.nishgrid.clienterp.service.PaymentService;
import org.nishgrid.clienterp.service.SaleService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/invoices")
public class SalesInvoiceController {

    @Autowired private SaleService saleService;
    @Autowired private PaymentService paymentService;
    @Autowired private InvoicePrintService printService;

    @GetMapping
    public List<InvoiceRowDTO> getInvoices(@RequestParam(value = "search", required = false) String search) {
        List<SalesInvoice> invoices = (search == null || search.isEmpty())
                ? saleService.getAllInvoices()
                : saleService.searchInvoices(search);
        return invoices.stream().map(this::convertToDto).collect(Collectors.toList());
    }

    @PostMapping("/{invoiceId}/payments")
    public ResponseEntity<Void> addPayment(@PathVariable("invoiceId") Long invoiceId, @RequestBody PaymentRequestDTO dto) {
        paymentService.addPayment(invoiceId, dto);
        return ResponseEntity.ok().build();
    }

    @GetMapping("/{invoiceId}/print")
    public ResponseEntity<byte[]> printInvoice(@PathVariable("invoiceId") Long invoiceId) {
        byte[] pdfBytes = printService.generateInvoicePdf(invoiceId);

        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_PDF);
        String filename = "invoice-" + invoiceId + ".pdf";
        headers.setContentDispositionFormData(filename, filename);
        headers.setCacheControl("must-revalidate, post-check=0, pre-check=0");

        return ResponseEntity.ok().headers(headers).body(pdfBytes);
    }

    private InvoiceRowDTO convertToDto(SalesInvoice si) {
        InvoiceRowDTO dto = new InvoiceRowDTO();
        dto.setId(si.getInvoiceId());
        dto.setInvoiceNo(si.getInvoiceNo());
        dto.setCustomerName(si.getCustomer().getName());
        dto.setInvoiceDate(si.getInvoiceDate());
        dto.setSalesType(si.getSalesType());
        dto.setPaymentMode(si.getPaymentMode());
        dto.setTotalAmount(si.getTotalAmount());
        dto.setNetAmount(si.getNetAmount());
        // **CORRECTED LINE**
//        dto.setStatus(si.getStatus().name());
        return dto;
    }
}