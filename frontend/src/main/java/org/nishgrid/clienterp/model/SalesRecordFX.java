package org.nishgrid.clienterp.model;

import javafx.beans.property.*;
import java.math.BigDecimal;
import java.time.LocalDate;

public class SalesRecordFX {
    private final LongProperty id;
    private final StringProperty invoiceNo;
    private final ObjectProperty<LocalDate> invoiceDate;
    private final StringProperty customerName;
    private final ObjectProperty<BigDecimal> netAmount;

    public SalesRecordFX(Long id, String invoiceNo, LocalDate invoiceDate, String customerName, BigDecimal netAmount) {
        this.id = new SimpleLongProperty(id);
        this.invoiceNo = new SimpleStringProperty(invoiceNo);
        this.invoiceDate = new SimpleObjectProperty<>(invoiceDate);
        this.customerName = new SimpleStringProperty(customerName);
        this.netAmount = new SimpleObjectProperty<>(netAmount);
    }

    public long getId() { return id.get(); }
    public LongProperty idProperty() { return id; }

    public String getInvoiceNo() { return invoiceNo.get(); }
    public StringProperty invoiceNoProperty() { return invoiceNo; }

    public LocalDate getInvoiceDate() { return invoiceDate.get(); }
    public ObjectProperty<LocalDate> invoiceDateProperty() { return invoiceDate; }

    public String getCustomerName() { return customerName.get(); }
    public StringProperty customerNameProperty() { return customerName; }

    public BigDecimal getNetAmount() { return netAmount.get(); }

    // This is the corrected method
    public ObjectProperty<BigDecimal> netAmountProperty() { return netAmount; }
}