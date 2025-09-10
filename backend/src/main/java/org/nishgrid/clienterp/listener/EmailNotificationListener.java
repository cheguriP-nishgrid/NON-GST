package org.nishgrid.clienterp.listener;

import org.nishgrid.clienterp.event.SaleAuditEvent;
import org.nishgrid.clienterp.service.EmailService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.transaction.event.TransactionPhase;
import org.springframework.transaction.event.TransactionalEventListener;

@Component
public class EmailNotificationListener {

    @Autowired
    private EmailService emailService;


    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    public void onSaleCreated(SaleAuditEvent event) {
        if ("CREATED".equals(event.getAction())) {
            Long invoiceId = event.getNewState().getInvoiceId();
            System.out.println("Sale transaction committed. Triggering email for invoice ID: " + invoiceId);
            emailService.sendInvoiceEmail(invoiceId);
        }
    }
}