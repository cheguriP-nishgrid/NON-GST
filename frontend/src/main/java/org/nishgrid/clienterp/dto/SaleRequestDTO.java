package org.nishgrid.clienterp.dto;

import java.time.LocalDate;
import java.util.List;

public class SaleRequestDTO {
    private Long customerId;
    private String customerName;
    private String customerMobile;
    private String customerEmail;
    private String customerAddress;
    private String customerGstin;
    private LocalDate customerCreatedAt;

    private Long invoiceId;
    private String invoiceNo;
    private LocalDate invoiceDate;
    private String salesType;
    private String paymentMode;
    private Double totalAmount;
    private Double discount;
    private Double gstPercent;
    private Double gstAmount;
    private Double cgst;
    private Double sgst;
    private Double netAmount;
    private String status;
    private String remarks;
    private String createdBy;
    private LocalDate createdAt;

    private List<SalesItemDTO> items;
    private List<PaymentDTO> payments;

    // Getters and setters for all fields
    // (Generate via IDE or Lombok, example below)

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getCustomerMobile() {
        return customerMobile;
    }

    public void setCustomerMobile(String customerMobile) {
        this.customerMobile = customerMobile;
    }

    public String getCustomerEmail() {
        return customerEmail;
    }

    public void setCustomerEmail(String customerEmail) {
        this.customerEmail = customerEmail;
    }

    public String getCustomerAddress() {
        return customerAddress;
    }

    public void setCustomerAddress(String customerAddress) {
        this.customerAddress = customerAddress;
    }

    public String getCustomerGstin() {
        return customerGstin;
    }

    public void setCustomerGstin(String customerGstin) {
        this.customerGstin = customerGstin;
    }

    public LocalDate getCustomerCreatedAt() {
        return customerCreatedAt;
    }

    public void setCustomerCreatedAt(LocalDate customerCreatedAt) {
        this.customerCreatedAt = customerCreatedAt;
    }

    public Long getInvoiceId() {
        return invoiceId;
    }

    public void setInvoiceId(Long invoiceId) {
        this.invoiceId = invoiceId;
    }

    public String getInvoiceNo() {
        return invoiceNo;
    }

    public void setInvoiceNo(String invoiceNo) {
        this.invoiceNo = invoiceNo;
    }

    public LocalDate getInvoiceDate() {
        return invoiceDate;
    }

    public void setInvoiceDate(LocalDate invoiceDate) {
        this.invoiceDate = invoiceDate;
    }

    public String getSalesType() {
        return salesType;
    }

    public void setSalesType(String salesType) {
        this.salesType = salesType;
    }

    public String getPaymentMode() {
        return paymentMode;
    }

    public void setPaymentMode(String paymentMode) {
        this.paymentMode = paymentMode;
    }

    public Double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(Double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public Double getDiscount() {
        return discount;
    }

    public void setDiscount(Double discount) {
        this.discount = discount;
    }

    public Double getGstPercent() {
        return gstPercent;
    }

    public void setGstPercent(Double gstPercent) {
        this.gstPercent = gstPercent;
    }

    public Double getGstAmount() {
        return gstAmount;
    }

    public void setGstAmount(Double gstAmount) {
        this.gstAmount = gstAmount;
    }

    public Double getCgst() {
        return cgst;
    }

    public void setCgst(Double cgst) {
        this.cgst = cgst;
    }

    public Double getSgst() {
        return sgst;
    }

    public void setSgst(Double sgst) {
        this.sgst = sgst;
    }

    public Double getNetAmount() {
        return netAmount;
    }

    public void setNetAmount(Double netAmount) {
        this.netAmount = netAmount;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    public String getCreatedBy() {
        return createdBy;
    }

    public void setCreatedBy(String createdBy) {
        this.createdBy = createdBy;
    }

    public LocalDate getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(LocalDate createdAt) {
        this.createdAt = createdAt;
    }

    public Long getCustomerId() { return customerId; }
    public void setCustomerId(Long customerId) { this.customerId = customerId; }
    // ... all others

    public List<SalesItemDTO> getItems() { return items; }
    public void setItems(List<SalesItemDTO> items) { this.items = items; }

    public List<PaymentDTO> getPayments() { return payments; }
    public void setPayments(List<PaymentDTO> payments) { this.payments = payments; }

    public static class SalesItemDTO {
        private String itemId;
        private String itemName;
        private String hsnCode;
        private String purity;
        private Double grossWeight;
        private Double netWeight;
        private Double wastagePercent;
        private Double ratePerGram;
        private Double makingCharge;
        private Double totalPrice;
        private Double taxAmount;

        public String getItemId() { return itemId; }
        public void setItemId(String itemId) { this.itemId = itemId; }
        public String getItemName() { return itemName; }
        public void setItemName(String itemName) { this.itemName = itemName; }
        public String getHsnCode() { return hsnCode; }
        public void setHsnCode(String hsnCode) { this.hsnCode = hsnCode; }
        public String getPurity() { return purity; }
        public void setPurity(String purity) { this.purity = purity; }
        public Double getGrossWeight() { return grossWeight; }
        public void setGrossWeight(Double grossWeight) { this.grossWeight = grossWeight; }
        public Double getNetWeight() { return netWeight; }
        public void setNetWeight(Double netWeight) { this.netWeight = netWeight; }
        public Double getWastagePercent() { return wastagePercent; }
        public void setWastagePercent(Double wastagePercent) { this.wastagePercent = wastagePercent; }
        public Double getRatePerGram() { return ratePerGram; }
        public void setRatePerGram(Double ratePerGram) { this.ratePerGram = ratePerGram; }
        public Double getMakingCharge() { return makingCharge; }
        public void setMakingCharge(Double makingCharge) { this.makingCharge = makingCharge; }
        public Double getTotalPrice() { return totalPrice; }
        public void setTotalPrice(Double totalPrice) { this.totalPrice = totalPrice; }
        public Double getTaxAmount() { return taxAmount; }
        public void setTaxAmount(Double taxAmount) { this.taxAmount = taxAmount; }
    }

    public static class PaymentDTO {
        private LocalDate paymentDate;
        private Double amount;
        private String mode;
        private String referenceNo;
        private String receivedBy;

        public LocalDate getPaymentDate() { return paymentDate; }
        public void setPaymentDate(LocalDate paymentDate) { this.paymentDate = paymentDate; }
        public Double getAmount() { return amount; }
        public void setAmount(Double amount) { this.amount = amount; }
        public String getMode() { return mode; }
        public void setMode(String mode) { this.mode = mode; }
        public String getReferenceNo() { return referenceNo; }
        public void setReferenceNo(String referenceNo) { this.referenceNo = referenceNo; }
        public String getReceivedBy() { return receivedBy; }
        public void setReceivedBy(String receivedBy) { this.receivedBy = receivedBy; }
    }
}
