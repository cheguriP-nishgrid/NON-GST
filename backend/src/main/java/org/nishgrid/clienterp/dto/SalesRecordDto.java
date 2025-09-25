package org.nishgrid.clienterp.dto;

import lombok.Data;
import java.math.BigDecimal;
import java.time.LocalDate;

@Data
public class SalesRecordDto {
    private Long id;
    private String invoiceNo;
    private LocalDate invoiceDate;
    private String customerName;
    private BigDecimal netAmount;

    public void setPaidAmount(BigDecimal safe) {
    }

    public void setDueAmount(BigDecimal safe) {
    }
}