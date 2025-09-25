package org.nishgrid.clienterp.dto;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties; // <-- IMPORT THIS
import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Data
@JsonIgnoreProperties(ignoreUnknown = true)
public class SalesInvoiceDto {
    private Long invoiceId;
    private String invoiceNo;
    private LocalDate invoiceDate;
    // No need to add the salesType field with this approach
    private String paymentMode;
    private BigDecimal totalAmount;
    private BigDecimal discount;
    private BigDecimal gstPercent;
    private BigDecimal netAmount;
    private String status;
    private String remarks;
    private CustomerDTO customer;
    private List<SalesItemDto> salesItems;
}