package org.nishgrid.clienterp.model;

import javafx.beans.property.*;

public class SalesReport {
    private final IntegerProperty reportId;
    private final StringProperty reportDate;
    private final StringProperty reportType;
    private final DoubleProperty totalSales;
    private final DoubleProperty totalTax;
    private final DoubleProperty totalDiscount;
    private final IntegerProperty totalItemsSold;
    private final IntegerProperty totalCustomers;
    private final StringProperty generatedOn;

    public SalesReport(int reportId, String reportDate, String reportType,
                       double totalSales, double totalTax, double totalDiscount,
                       int totalItemsSold, int totalCustomers, String generatedOn) {
        this.reportId = new SimpleIntegerProperty(reportId);
        this.reportDate = new SimpleStringProperty(reportDate);
        this.reportType = new SimpleStringProperty(reportType);
        this.totalSales = new SimpleDoubleProperty(totalSales);
        this.totalTax = new SimpleDoubleProperty(totalTax);
        this.totalDiscount = new SimpleDoubleProperty(totalDiscount);
        this.totalItemsSold = new SimpleIntegerProperty(totalItemsSold);
        this.totalCustomers = new SimpleIntegerProperty(totalCustomers);
        this.generatedOn = new SimpleStringProperty(generatedOn);
    }

    public int getReportId() { return reportId.get(); }
    public IntegerProperty reportIdProperty() { return reportId; }

    public String getReportDate() { return reportDate.get(); }
    public StringProperty reportDateProperty() { return reportDate; }

    public String getReportType() { return reportType.get(); }
    public StringProperty reportTypeProperty() { return reportType; }

    public double getTotalSales() { return totalSales.get(); }
    public DoubleProperty totalSalesProperty() { return totalSales; }

    public double getTotalTax() { return totalTax.get(); }
    public DoubleProperty totalTaxProperty() { return totalTax; }

    public double getTotalDiscount() { return totalDiscount.get(); }
    public DoubleProperty totalDiscountProperty() { return totalDiscount; }

    public int getTotalItemsSold() { return totalItemsSold.get(); }
    public IntegerProperty totalItemsSoldProperty() { return totalItemsSold; }

    public int getTotalCustomers() { return totalCustomers.get(); }
    public IntegerProperty totalCustomersProperty() { return totalCustomers; }

    public String getGeneratedOn() { return generatedOn.get(); }
    public StringProperty generatedOnProperty() { return generatedOn; }
}
