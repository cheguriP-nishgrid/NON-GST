package org.nishgrid.clienterp.controller;

import org.nishgrid.clienterp.dto.*;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.model.SalesItem;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.nishgrid.clienterp.repository.SalesItemRepository;
import org.nishgrid.clienterp.repository.SalesReturnRepository;
import org.nishgrid.clienterp.service.InvoicePrintService;
import org.nishgrid.clienterp.service.PaymentService;
import org.nishgrid.clienterp.service.ReturnService;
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
@CrossOrigin(origins = "*")
public class SalesInvoiceController {

    @Autowired private SaleService saleService;
    @Autowired private PaymentService paymentService;
    @Autowired private InvoicePrintService printService;
    @Autowired private ReturnService returnService;
    @Autowired private SalesInvoiceRepository salesInvoiceRepository;
    @Autowired private SalesItemRepository salesItemRepository;
    @Autowired private SalesReturnRepository salesReturnRepository;

    // ------------------------- GET APIS -------------------------

    // Get all invoices or search
    @GetMapping
    public List<InvoiceRowDTO> getInvoices(@RequestParam(value = "search", required = false) String search) {
        List<SalesInvoice> invoices = (search == null || search.trim().isEmpty())
                ? saleService.getAllInvoices()
                : saleService.searchInvoices(search);
        return invoices.stream().map(this::convertToDto).collect(Collectors.toList());
    }

    // Get all invoices for selection dropdown
    @GetMapping("/selection")
    public List<InvoiceSelectionDTO> getPaidInvoicesForSelection() {
        return salesInvoiceRepository.findByStatusIgnoreCase("Paid").stream()
                .map(inv -> new InvoiceSelectionDTO(inv.getInvoiceId(), inv.getInvoiceNo()))
                .collect(Collectors.toList());
    }

    // Get items for a specific invoice
    @GetMapping("/{invoiceId}/items")
    public ResponseEntity<List<SalesItemSelectionDTO>> getItemsForInvoice(@PathVariable("invoiceId") Long invoiceId) {
        List<SalesItemSelectionDTO> items = saleService.getItemsForInvoice(invoiceId);
        return ResponseEntity.ok(items);
    }

    // Get returnable items for a specific invoice
    @GetMapping("/{invoiceId}/items/not-returned")
    public ResponseEntity<?> getNotReturnedItems(@PathVariable("invoiceId") Long invoiceId) {
        List<SalesItem> allItems = salesItemRepository.findByInvoice_InvoiceId(invoiceId);

        List<SalesItemSelectionDTO> returnableItems = allItems.stream()
                .map(item -> {
                    int returnedQty = salesReturnRepository.findBySalesItem_SalesItemId(item.getSalesItemId())
                            .stream()
                            .mapToInt(sr -> sr.getQuantity() != null ? sr.getQuantity() : 0)
                            .sum();
                    int remaining = item.getQuantity() - returnedQty;
                    if (remaining > 0) {
                        SalesItemSelectionDTO dto = new SalesItemSelectionDTO();
                        dto.setId(item.getSalesItemId());
                        dto.setName(item.getItemName());
                        dto.setQuantityRemaining(remaining);
                        return dto;
                    }
                    return null;
                })
                .filter(dto -> dto != null)
                .collect(Collectors.toList());

        return ResponseEntity.ok(new ApiResponse<>(true,
                returnableItems.isEmpty() ? "No returnable items for this invoice" : "Returnable items fetched successfully",
                returnableItems));
    }

    // ------------------------- POST APIS -------------------------

    // Add payment to an invoice
    @PostMapping("/{invoiceId}/payments")
    public ResponseEntity<?> addPayment(@PathVariable("invoiceId") Long invoiceId,
                                        @RequestBody PaymentRequestDTO dto) {
        try {
            paymentService.addPayment(invoiceId, dto);
            return ResponseEntity.ok(new ApiResponse<>(true, "Payment added successfully", null));
        } catch (Exception e) {
            return ResponseEntity.status(500)
                    .body(new ApiResponse<>(false, "Error adding payment: " + e.getMessage(), null));
        }
    }

    // Process a return for an invoice
    @PostMapping("/{invoiceId}/returns")
    public ResponseEntity<?> processReturn(@PathVariable("invoiceId") Long invoiceId,
                                           @RequestBody ReturnRequestDTO dto) {
        try {
            dto.setInvoiceId(invoiceId);
            returnService.processReturn(dto);

            // Fetch updated invoice
            SalesInvoice updatedInvoice = salesInvoiceRepository.findById(invoiceId)
                    .orElseThrow(() -> new RuntimeException("Invoice not found after return"));

            InvoiceRowDTO invoiceDto = convertToDto(updatedInvoice);

            return ResponseEntity.ok(new ApiResponse<>(true, "Return processed successfully", invoiceDto));
        } catch (Exception e) {
            return ResponseEntity.status(500)
                    .body(new ApiResponse<>(false, "Error processing return: " + e.getMessage(), null));
        }
    }

    // ------------------------- PRINT API -------------------------

    // Print invoice PDF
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

    // ------------------------- HELPER METHODS -------------------------

    // Convert entity to DTO
    private InvoiceRowDTO convertToDto(SalesInvoice si) {
        InvoiceRowDTO dto = new InvoiceRowDTO();
        dto.setId(si.getInvoiceId());
        dto.setInvoiceNo(si.getInvoiceNo());
        if (si.getCustomer() != null) {
            dto.setCustomerName(si.getCustomer().getName());
        }
        dto.setInvoiceDate(si.getInvoiceDate());
        dto.setSalesType(si.getSalesType());
        dto.setPaymentMode(si.getPaymentMode());
        dto.setTotalAmount(si.getTotalAmount());
        dto.setNetAmount(si.getNetAmount());
        dto.setStatus(si.getStatus());
        dto.setPaidAmount(si.getPaidAmount());
        dto.setDueAmount(si.getDueAmount());
        return dto;
    }

    // Generic API response
    public static class ApiResponse<T> {
        private boolean success;
        private String message;
        private T data;

        public ApiResponse(boolean success, String message, T data) {
            this.success = success;
            this.message = message;
            this.data = data;
        }

        public boolean isSuccess() { return success; }
        public void setSuccess(boolean success) { this.success = success; }
        public String getMessage() { return message; }
        public void setMessage(String message) { this.message = message; }
        public T getData() { return data; }
        public void setData(T data) { this.data = data; }
    }
}
