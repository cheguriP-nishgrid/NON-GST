package org.nishgrid.clienterp.dto;

import lombok.Data;

import java.time.LocalDate;
import java.util.List;

@Data
public class SaleRequestDTO {
    // Customer Info
    private String customerName;
    private String customerMobile;
    private String customerEmail;
    private String customerAddress;
    private String customerGstin;

    // Invoice Info
    private String paymentMode;
    private String otherPaymentMode; // For custom payment text
    private double discount;
    private double gstPercent;
    private String remarks;

    // Sales Items
    private List<SalesItemDTO> items;

    public void setInvoiceDate(LocalDate value) {
    }

    @Data
    public static class SalesItemDTO {
        private String itemName;
        private String hsnCode;
        private String purity;
        private double grossWeight;
        private double netWeight;
        private double ratePerGram;
        private double makingCharge;
        private double totalPrice; // Calculated on frontend: (netWeight * rate) + makingCharge
    }
}