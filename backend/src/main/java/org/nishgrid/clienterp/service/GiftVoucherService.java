package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import org.nishgrid.clienterp.dto.GiftVoucherCreateDTO;
import org.nishgrid.clienterp.model.Customer;
import org.nishgrid.clienterp.model.GiftVoucher;
import org.nishgrid.clienterp.repository.CustomerRepository;
import org.nishgrid.clienterp.repository.GiftVoucherRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.security.SecureRandom;
import java.util.List;

@Service
public class GiftVoucherService {

    @Autowired private GiftVoucherRepository voucherRepository;
    @Autowired private CustomerRepository customerRepository;

    public List<GiftVoucher> getAllVouchers() {
        return voucherRepository.findAll();
    }

    public GiftVoucher createVoucher(GiftVoucherCreateDTO dto) {
        Customer customer = customerRepository.findById(dto.getCustomerId())
                .orElseThrow(() -> new EntityNotFoundException("Customer not found with ID: " + dto.getCustomerId()));

        GiftVoucher voucher = new GiftVoucher();
        voucher.setCustomer(customer);
        voucher.setValue(dto.getValue());
        voucher.setUsedStatus("Unused");
        voucher.setVoucherCode(generateUniqueVoucherCode());

        return voucherRepository.save(voucher);
    }

    public GiftVoucher updateVoucherStatus(Long id, String status) {
        GiftVoucher voucher = voucherRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Voucher not found with ID: " + id));
        voucher.setUsedStatus(status);
        return voucherRepository.save(voucher);
    }

    public void deleteVoucher(Long id) {
        if (!voucherRepository.existsById(id)) {
            throw new EntityNotFoundException("Voucher not found with ID: " + id);
        }
        voucherRepository.deleteById(id);
    }

    private String generateUniqueVoucherCode() {
        // Simple 8-digit numeric code generator
        SecureRandom random = new SecureRandom();
        int num = random.nextInt(90000000) + 10000000;
        return String.valueOf(num);
    }
}