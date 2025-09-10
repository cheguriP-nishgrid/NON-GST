package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import org.nishgrid.clienterp.model.EmailLog;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.repository.EmailLogRepository;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional; // 1. Add this import

import java.time.LocalDateTime;

@Service
public class EmailService {

    @Autowired private JavaMailSender javaMailSender;
    @Autowired private EmailLogRepository emailLogRepository;
    @Autowired private SalesInvoiceRepository invoiceRepository;

    @Async
    @Transactional // 2. Add this annotation
    public void sendInvoiceEmail(Long invoiceId) {
        SalesInvoice invoice = invoiceRepository.findById(invoiceId)
                .orElseThrow(() -> new EntityNotFoundException("Invoice not found: " + invoiceId));

        EmailLog log = new EmailLog();
        log.setSalesInvoice(invoice);
        log.setCustomer(invoice.getCustomer());
        log.setEmailAddress(invoice.getCustomer().getEmail());
        log.setStatus(EmailLog.EmailStatus.PENDING);
        log.setSentTime(LocalDateTime.now());
        emailLogRepository.save(log); // Save the initial "PENDING" log

        try {
            SimpleMailMessage message = new SimpleMailMessage();
            message.setTo(invoice.getCustomer().getEmail());
            message.setSubject("Your Invoice from NishGrid ERP: " + invoice.getInvoiceNo());
            message.setText("Dear " + invoice.getCustomer().getName() + ",\n\n" +
                    "Thank you for your purchase. Your total amount is " + invoice.getNetAmount() + ".\n\n" +
                    "Regards,\nNishGrid ERP");

            javaMailSender.send(message);

            log.setStatus(EmailLog.EmailStatus.SENT); // Update the status in memory
        } catch (Exception e) {
            log.setStatus(EmailLog.EmailStatus.FAILED); // Update the status in memory
            log.setErrorMessage(e.getMessage());
        }
        // The transaction will automatically save the final state of the 'log' object when the method completes.
        // No need to call .save() a second time.
    }
}