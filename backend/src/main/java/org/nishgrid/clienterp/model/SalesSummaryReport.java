package org.nishgrid.clienterp.model;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "sales_summary_report") // Explicitly define table name for clarity
public class SalesSummaryReport {

    public enum ReportType {
        DAILY,
        MONTHLY,
        YEARLY,
        FINANCIAL_YEAR,
        CUSTOM,
        MONTHLY_BREAKDOWN
    }

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long reportId;

    @Column(nullable = false)
    private Integer clientId;

    private LocalDate reportDate;

    @Enumerated(EnumType.STRING)
    @Column(length = 30) // MODIFICATION: Set length to match the VARCHAR(30) executed in SQL
    private ReportType reportType;

    @Column(precision = 19, scale = 4)
    private BigDecimal totalSales;

    @Column(precision = 19, scale = 4)
    private BigDecimal totalTax;

    @Column(precision = 19, scale = 4)
    private BigDecimal totalDiscount;

    private int totalItemsSold;
    private int totalCustomers;
    private LocalDateTime generatedOn;

    public Long getReportId() {
        return reportId;
    }

    public void setReportId(Long reportId) {
        this.reportId = reportId;
    }

    public Integer getClientId() {
        return clientId;
    }

    public void setClientId(Integer clientId) {
        this.clientId = clientId;
    }

    public LocalDate getReportDate() {
        return reportDate;
    }

    public void setReportDate(LocalDate reportDate) {
        this.reportDate = reportDate;
    }

    public ReportType getReportType() {
        return reportType;
    }

    public void setReportType(ReportType reportType) {
        this.reportType = reportType;
    }

    public BigDecimal getTotalSales() {
        return totalSales;
    }

    public void setTotalSales(BigDecimal totalSales) {
        this.totalSales = totalSales;
    }

    public BigDecimal getTotalTax() {
        return totalTax;
    }

    public void setTotalTax(BigDecimal totalTax) {
        this.totalTax = totalTax;
    }

    public BigDecimal getTotalDiscount() {
        return totalDiscount;
    }

    public void setTotalDiscount(BigDecimal totalDiscount) {
        this.totalDiscount = totalDiscount;
    }

    public int getTotalItemsSold() {
        return totalItemsSold;
    }

    public void setTotalItemsSold(int totalItemsSold) {
        this.totalItemsSold = totalItemsSold;
    }

    public int getTotalCustomers() {
        return totalCustomers;
    }

    public void setTotalCustomers(int totalCustomers) {
        this.totalCustomers = totalCustomers;
    }

    public LocalDateTime getGeneratedOn() {
        return generatedOn;
    }

    public void setGeneratedOn(LocalDateTime generatedOn) {
        this.generatedOn = generatedOn;
    }
}