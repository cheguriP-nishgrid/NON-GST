package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import org.nishgrid.clienterp.dto.CustomerKycDTO;
import org.nishgrid.clienterp.model.Customer;
import org.nishgrid.clienterp.model.CustomerKyc;
import org.nishgrid.clienterp.repository.CustomerKycRepository;
import org.nishgrid.clienterp.repository.CustomerRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
public class CustomerKycService {

    @Autowired private CustomerKycRepository kycRepository;
    @Autowired private CustomerRepository customerRepository;

    public List<CustomerKyc> getAllKycRecords() {
        return kycRepository.findAll();
    }

    @Transactional
    public CustomerKyc createKyc(Long customerId, CustomerKycDTO dto) {
        Customer customer = customerRepository.findById(customerId)
                .orElseThrow(() -> new EntityNotFoundException("Customer not found with ID: " + customerId));

        if (kycRepository.findByCustomerCustomerId(customerId).isPresent()) {
            throw new IllegalStateException("KYC record already exists for customer ID: " + customerId);
        }

        CustomerKyc kyc = new CustomerKyc();
        kyc.setCustomer(customer);
        kyc.setPanNumber(dto.getPanNumber());
        kyc.setAadhaarNumber(dto.getAadhaarNumber());
        kyc.setPhotoPath(dto.getPhotoPath());
        kyc.setVerifiedBy(dto.getVerifiedBy());
        kyc.setVerifiedOn(LocalDateTime.now());
        kyc.setRemarks(dto.getRemarks());

        return kycRepository.save(kyc);
    }

    // New method to update a KYC record
    @Transactional
    public CustomerKyc updateKyc(Long customerId, CustomerKycDTO dto) {
        CustomerKyc existingKyc = kycRepository.findByCustomerCustomerId(customerId)
                .orElseThrow(() -> new EntityNotFoundException("KYC record not found for customer ID: " + customerId));

        existingKyc.setPanNumber(dto.getPanNumber());
        existingKyc.setAadhaarNumber(dto.getAadhaarNumber());
        existingKyc.setPhotoPath(dto.getPhotoPath());
        existingKyc.setVerifiedBy(dto.getVerifiedBy());
        existingKyc.setVerifiedOn(LocalDateTime.now());
        existingKyc.setRemarks(dto.getRemarks());

        return kycRepository.save(existingKyc);
    }

    // New method to delete a KYC record
    @Transactional
    public void deleteKyc(Long customerId) {
        CustomerKyc kycToDelete = kycRepository.findByCustomerCustomerId(customerId)
                .orElseThrow(() -> new EntityNotFoundException("KYC record not found for customer ID: " + customerId));

        kycRepository.delete(kycToDelete);
    }
}