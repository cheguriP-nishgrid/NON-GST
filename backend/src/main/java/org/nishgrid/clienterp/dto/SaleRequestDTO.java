package org.nishgrid.clienterp.dto;

import lombok.Data;

import java.time.LocalDate;
import java.util.List;

@Data
public class SaleRequestDTO {

    // --- Customer Info ---
    private Long customerId;           // optional, for updates
    private String customerName;
    private String customerMobile;
    private String customerEmail;
    private String customerAddress;
    private String customerGstin;
    private LocalDate customerCreatedAt;

    // --- Invoice Info ---
    private Long invoiceId;            // optional, for updates
    private String invoiceNo;
    private LocalDate invoiceDate;
    private String salesType;          // e.g., Cash / Credit / EMI
    private String paymentMode;        // e.g., Cash / UPI / Card
    private double totalAmount;
    private double discount;
    private double gstPercent;
    private double gstAmount;
    private double cgst;
    private double sgst;
    private double netAmount;
    private String status;             // e.g., Completed / Pending / Returned
    private String remarks;
    private String createdBy;
    private LocalDate createdAt;

    // --- Sales Items ---
    private List<SalesItemDTO> items;

    // --- Payments Received ---
    private List<PaymentDTO> payments;

    @Data
    public static class SalesItemDTO {
        private Long salesItemId;       // optional, for updates
        private Long invoiceId;         // optional, link to invoice
        private Long itemId;
        private String itemName;
        private String hsnCode;
        private String purity;
        private double grossWeight;
        private double netWeight;
        private double wastagePercent;
        private double ratePerGram;
        private double makingCharge;
        private double totalPrice;
        private double taxAmount;
    }

    @Data
    public static class PaymentDTO {
        private Long paymentId;         // optional, for updates
        private Long invoiceId;         // optional, link to invoice
        private LocalDate paymentDate;
        private double amount;
        private String mode;
        private String referenceNo;
        private String receivedBy;
    }
}
