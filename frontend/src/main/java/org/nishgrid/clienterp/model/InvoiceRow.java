package org.nishgrid.clienterp.model;

import javafx.beans.property.*;
import java.time.LocalDate;

public class InvoiceRow {
    private final LongProperty id;
    private final StringProperty invoiceNo;
    private final StringProperty customerName;
    private final ObjectProperty<LocalDate> invoiceDate;
    private final StringProperty salesType;
    private final StringProperty paymentMode;
    private final DoubleProperty totalAmount;
    private final DoubleProperty netAmount;
    private final StringProperty status;

    public InvoiceRow(long id, String invoiceNo, String customerName, LocalDate invoiceDate, String salesType,
                      String paymentMode, double totalAmount, double netAmount, String status) {
        this.id = new SimpleLongProperty(id);
        this.invoiceNo = new SimpleStringProperty(invoiceNo);
        this.customerName = new SimpleStringProperty(customerName);
        this.invoiceDate = new SimpleObjectProperty<>(invoiceDate);
        this.salesType = new SimpleStringProperty(salesType);
        this.paymentMode = new SimpleStringProperty(paymentMode);
        this.totalAmount = new SimpleDoubleProperty(totalAmount);
        this.netAmount = new SimpleDoubleProperty(netAmount);
        this.status = new SimpleStringProperty(status);
    }

    // Getters
    public long getId() { return id.get(); }
    public String getInvoiceNo() { return invoiceNo.get(); }
    public String getCustomerName() { return customerName.get(); }
    public LocalDate getInvoiceDate() { return invoiceDate.get(); }
    public String getSalesType() { return salesType.get(); }
    public String getPaymentMode() { return paymentMode.get(); }
    public double getTotalAmount() { return totalAmount.get(); }
    public double getNetAmount() { return netAmount.get(); }
    public String getStatus() { return status.get(); }

    // Properties
    public LongProperty idProperty() { return id; }
    public StringProperty invoiceNoProperty() { return invoiceNo; }
    public StringProperty customerNameProperty() { return customerName; }
    public ObjectProperty<LocalDate> invoiceDateProperty() { return invoiceDate; }
    public StringProperty salesTypeProperty() { return salesType; }
    public StringProperty paymentModeProperty() { return paymentMode; }
    public DoubleProperty totalAmountProperty() { return totalAmount; }
    public DoubleProperty netAmountProperty() { return netAmount; }
    public StringProperty statusProperty() { return status; }
}