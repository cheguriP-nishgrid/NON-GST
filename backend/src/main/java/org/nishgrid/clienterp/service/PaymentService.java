package org.nishgrid.clienterp.service;

import jakarta.transaction.Transactional;
import org.nishgrid.clienterp.dto.PaymentRequestDTO;
import org.nishgrid.clienterp.model.PaymentReceived;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.repository.PaymentReceivedRepository;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal; // Import this

@Service
public class PaymentService {

    @Autowired private SalesInvoiceRepository salesInvoiceRepository;
    @Autowired private PaymentReceivedRepository paymentReceivedRepository;

    @Transactional
    public void addPayment(Long invoiceId, PaymentRequestDTO dto) {
        SalesInvoice invoice = salesInvoiceRepository.findById(invoiceId)
                .orElseThrow(() -> new RuntimeException("Invoice not found"));

        PaymentReceived payment = new PaymentReceived();
        payment.setInvoice(invoice);
        payment.setAmount(dto.getAmount());
        payment.setPaymentDate(dto.getPaymentDate());
        payment.setMode(dto.getMode());
        payment.setReferenceNo(dto.getReferenceNo());
        payment.setReceivedBy(dto.getReceivedBy());
        paymentReceivedRepository.save(payment);

        // --- THIS IS THE FIX: Use BigDecimal for all calculations ---
        BigDecimal currentPaidAmount = invoice.getPaidAmount() != null ? invoice.getPaidAmount() : BigDecimal.ZERO;
        BigDecimal newPaidAmount = currentPaidAmount.add(dto.getAmount());

        invoice.setPaidAmount(newPaidAmount);

        BigDecimal balanceAmount = invoice.getNetAmount().subtract(newPaidAmount);
        invoice.setBalanceAmount(balanceAmount);

        // Use compareTo for BigDecimal comparison
        if (balanceAmount.compareTo(BigDecimal.ZERO) <= 0) {
            invoice.setStatus("PAID");
        } else {
            invoice.setStatus("PARTIALLY_PAID");
        }

        salesInvoiceRepository.save(invoice);
    }
}