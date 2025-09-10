package org.nishgrid.clienterp.dto;

import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;

@Data
public class EmployeeRegistrationRequest {
    private String fullName;
    private String gender;
    private LocalDate dob;
    private LocalDate doj;
    private String department;
    private String designation;
    private String mobileNumber1;
    private String mobileNumber2;
    private String email;
    private String aadhaarNumber;
    private String panCardNumber;
    private String aadhaarCardDocument;
    private String panCardDocument;
    private String address;
    private String status;
    private String photo;
    private String fingerPrint;


    private BigDecimal basicSalary;
    private BigDecimal hra;
    private BigDecimal otherAllowances;
    private BigDecimal pfDeduction;
    private BigDecimal esiDeduction;
    private BigDecimal tdsDeduction;
}
