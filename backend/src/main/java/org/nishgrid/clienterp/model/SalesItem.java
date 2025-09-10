package org.nishgrid.clienterp.model;

import jakarta.persistence.*;
import java.math.BigDecimal;

@Entity
@Table(name = "sales_items")
public class SalesItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long salesItemId;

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

    // --- ADDED MISSING FIELDS ---
    private Double subTotal;
    private Double discountPercent;

    @ManyToOne
    @JoinColumn(name = "invoice_id")
    private SalesInvoice invoice;

    // --- GETTERS AND SETTERS ---
    public Long getSalesItemId() { return salesItemId; }
    public void setSalesItemId(Long salesItemId) { this.salesItemId = salesItemId; }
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
    public SalesInvoice getInvoice() { return invoice; }
    public void setInvoice(SalesInvoice invoice) { this.invoice = invoice; }

    // --- GETTERS AND SETTERS FOR ADDED FIELDS ---
    public Double getSubTotal() { return subTotal; }
    public void setSubTotal(Double subTotal) { this.subTotal = subTotal; }
    public Double getDiscountPercent() { return discountPercent; }
    public void setDiscountPercent(Double discountPercent) { this.discountPercent = discountPercent; }
}