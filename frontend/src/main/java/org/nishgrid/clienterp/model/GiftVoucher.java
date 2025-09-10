package org.nishgrid.clienterp.model;

import javafx.beans.property.*;

public class GiftVoucher {
    private final LongProperty id = new SimpleLongProperty();
    private final StringProperty voucherCode = new SimpleStringProperty();
    private final IntegerProperty customerId = new SimpleIntegerProperty();
    private final DoubleProperty value = new SimpleDoubleProperty();
    private final StringProperty usedStatus = new SimpleStringProperty();

    public GiftVoucher(long id, String code, int customerId, double value, String status) {
        this.id.set(id);
        this.voucherCode.set(code);
        this.customerId.set(customerId);
        this.value.set(value);
        this.usedStatus.set(status);
    }

    public long getId() { return id.get(); }
    public LongProperty idProperty() { return id; }
    public String getVoucherCode() { return voucherCode.get(); }
    public StringProperty voucherCodeProperty() { return voucherCode; }
    public IntegerProperty customerIdProperty() { return customerId; }
    public DoubleProperty valueProperty() { return value; }
    public StringProperty usedStatusProperty() { return usedStatus; }

    public void setUsedStatus(String s) { this.usedStatus.set(s); }
}