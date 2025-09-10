package org.nishgrid.clienterp.dto;

public class DailySummaryDTO {
    private Double totalSales;
    private Double totalTax;
    private Double totalDiscount;
    private Long totalItemsSold;
    private Long totalCustomers;

    // This constructor is now correctly implemented
    public DailySummaryDTO(Double totalSales, Double totalTax, Double totalDiscount, Long totalItemsSold, Long totalCustomers) {
        this.totalSales = totalSales;
        this.totalTax = totalTax;
        this.totalDiscount = totalDiscount;
        this.totalItemsSold = totalItemsSold;
        this.totalCustomers = totalCustomers;
    }

    // Getters
    public Double getTotalSales() { return totalSales; }
    public Double getTotalTax() { return totalTax; }
    public Double getTotalDiscount() { return totalDiscount; }
    public Long getTotalItemsSold() { return totalItemsSold; }
    public Long getTotalCustomers() { return totalCustomers; }
}