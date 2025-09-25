package org.nishgrid.clienterp.dto;

import lombok.Data;
import java.math.BigDecimal;
import java.util.List;

@Data
public class SaleRequestDTO {
    private String customerName;
    private String customerMobile;
    private String customerEmail;
    private String customerAddress;
    private String customerState;
    private String customerGstin;
    private String paymentMode;
    private String otherPaymentMode;
    private BigDecimal discount;
    private BigDecimal gstPercent;
    private String remarks;
    private List<SaleItemDTO> items;
}