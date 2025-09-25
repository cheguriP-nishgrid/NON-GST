package org.nishgrid.clienterp.dto;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

public class SaleUpdateDTO {
    private LocalDate invoiceDate;
    private String paymentMode;
    private String remarks;
    private String status;
    private BigDecimal paidAmount;
    private List<SaleItemDTO> items;
    private BigDecimal discount;
    private BigDecimal gstPercent;
    private String customerState;

    public LocalDate getInvoiceDate() {
        return invoiceDate;
    }
    public void setInvoiceDate(LocalDate invoiceDate) {
        this.invoiceDate = invoiceDate;
    }

    public String getPaymentMode() {
        return paymentMode;
    }
    public void setPaymentMode(String paymentMode) {
        this.paymentMode = paymentMode;
    }

    public String getRemarks() {
        return remarks;
    }
    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }

    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }

    public BigDecimal getPaidAmount() {
        return paidAmount;
    }
    public void setPaidAmount(BigDecimal paidAmount) {
        this.paidAmount = paidAmount;
    }

    public List<SaleItemDTO> getItems() {
        return items;
    }
    public void setItems(List<SaleItemDTO> items) {
        this.items = items;
    }

    public BigDecimal getDiscount() {
        return discount;
    }
    public void setDiscount(BigDecimal discount) {
        this.discount = discount;
    }

    public BigDecimal getGstPercent() {
        return gstPercent;
    }
    public void setGstPercent(BigDecimal gstPercent) {
        this.gstPercent = gstPercent;
    }

    public String getCustomerState() {
        return customerState;
    }
    public void setCustomerState(String customerState) {
        this.customerState = customerState;
    }
}
