package org.nishgrid.clienterp.model;

import com.fasterxml.jackson.annotation.JsonBackReference;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;

import java.math.BigDecimal;

@Entity
@Table(name = "sales_items")
@Getter
@Setter
public class SalesItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long salesItemId;

    private String itemName;
    private String hsnCode;
    private String purity;
    private Double grossWeight;
    private Double netWeight; // used as "quantity" for returns
    private BigDecimal ratePerGram;
    private BigDecimal makingCharge;
    private BigDecimal totalPrice;
    private BigDecimal discountPercent;
    private BigDecimal subTotal;

    @JsonBackReference
    @ManyToOne
    @JoinColumn(name = "invoice_id")
    private SalesInvoice invoice;

    public BigDecimal getDiscountPercent() {
        return discountPercent != null ? discountPercent : BigDecimal.ZERO;
    }

    public BigDecimal getSubTotal() {
        if (subTotal != null) return subTotal;
        BigDecimal weight = netWeight != null ? BigDecimal.valueOf(netWeight) : BigDecimal.ZERO;
        BigDecimal rate = ratePerGram != null ? ratePerGram : BigDecimal.ZERO;
        BigDecimal making = makingCharge != null ? makingCharge : BigDecimal.ZERO;
        BigDecimal gross = rate.add(making).multiply(weight);
        if (discountPercent != null) {
            return gross.subtract(gross.multiply(discountPercent).divide(BigDecimal.valueOf(100)));
        }
        return gross;
    }

    public String getName() {
        return itemName;
    }

    public int getQuantity() {
        return netWeight != null ? netWeight.intValue() : 0;
    }
}
