package org.nishgrid.clienterp.model;

import javafx.beans.property.*;

public class CustomerKyc {
    private final IntegerProperty kycId = new SimpleIntegerProperty();
    private final IntegerProperty customerId = new SimpleIntegerProperty();
    private final StringProperty panNumber = new SimpleStringProperty();
    private final StringProperty aadhaarNumber = new SimpleStringProperty();
    private final StringProperty photoPath = new SimpleStringProperty();
    private final StringProperty verifiedBy = new SimpleStringProperty();
    private final StringProperty verifiedOn = new SimpleStringProperty();
    private final StringProperty remarks = new SimpleStringProperty();

    public CustomerKyc(int kycId, int customerId, String pan, String aadhaar,
                       String photoPath, String verifiedBy, String verifiedOn, String remarks) {
        this.kycId.set(kycId);
        this.customerId.set(customerId);
        this.panNumber.set(pan);
        this.aadhaarNumber.set(aadhaar);
        this.photoPath.set(photoPath);
        this.verifiedBy.set(verifiedBy);
        this.verifiedOn.set(verifiedOn);
        this.remarks.set(remarks);
    }

    public IntegerProperty kycIdProperty() { return kycId; }
    public IntegerProperty customerIdProperty() { return customerId; }
    public StringProperty panNumberProperty() { return panNumber; }
    public StringProperty aadhaarNumberProperty() { return aadhaarNumber; }
    public StringProperty photoPathProperty() { return photoPath; }
    public StringProperty verifiedByProperty() { return verifiedBy; }
    public StringProperty verifiedOnProperty() { return verifiedOn; }
    public StringProperty remarksProperty() { return remarks; }

    public void setPanNumber(String s) { this.panNumber.set(s); }
    public void setAadhaarNumber(String s) { this.aadhaarNumber.set(s); }
    public void setPhotoPath(String s) { this.photoPath.set(s); }
    public void setVerifiedBy(String s) { this.verifiedBy.set(s); }
    public void setVerifiedOn(String s) { this.verifiedOn.set(s); }
    public void setRemarks(String s) { this.remarks.set(s); }
}
