package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import org.nishgrid.clienterp.dto.PaymentRequestDTO;
import org.nishgrid.clienterp.model.PaymentReceived;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.repository.PaymentReceivedRepository;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class PaymentService {

    @Autowired private SalesInvoiceRepository invoiceRepository;
    @Autowired private PaymentReceivedRepository paymentRepository;

    @Transactional
    public PaymentReceived addPayment(Long invoiceId, PaymentRequestDTO dto) {
        SalesInvoice invoice = invoiceRepository.findById(invoiceId)
                .orElseThrow(() -> new EntityNotFoundException("Invoice not found: " + invoiceId));

        PaymentReceived payment = new PaymentReceived();
        payment.setInvoice(invoice);
        payment.setAmount(dto.getAmount());
        payment.setMode(dto.getMode());
        payment.setPaymentDate(dto.getPaymentDate());
        payment.setReferenceNo(dto.getReferenceNo());
        payment.setReceivedBy(dto.getReceivedBy());

        // You could add logic here to update the invoice status if fully paid

        return paymentRepository.save(payment);
    }
}