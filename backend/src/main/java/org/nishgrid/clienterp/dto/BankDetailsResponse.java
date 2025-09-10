package org.nishgrid.clienterp.dto;

import lombok.Data;
import org.nishgrid.clienterp.model.BankDetails;

@Data
public class BankDetailsResponse {
    private Long bankId;
    private String accountName;
    private String bankName;
    private String branchName;
    private String accountNumber;
    private String ifscCode;
    private String qrCodePath;
    private BankDetails.Status status;

    public static BankDetailsResponse fromEntity(BankDetails bankDetails) {
        BankDetailsResponse dto = new BankDetailsResponse();
        dto.setBankId(bankDetails.getBankId());
        dto.setAccountName(bankDetails.getAccountName());
        dto.setBankName(bankDetails.getBankName());
        dto.setBranchName(bankDetails.getBranchName());
        dto.setAccountNumber(bankDetails.getAccountNumber());
        dto.setIfscCode(bankDetails.getIfscCode());
        dto.setQrCodePath(bankDetails.getQrCodePath());
        dto.setStatus(bankDetails.getStatus());
        return dto;
    }
}