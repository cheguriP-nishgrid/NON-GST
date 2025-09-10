package org.nishgrid.clienterp.controller;

import org.nishgrid.clienterp.service.EmailService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/emails")
public class EmailController {
    @Autowired
    private EmailService emailService;

    @PostMapping("/send/invoice/{invoiceId}")
    public ResponseEntity<Void> sendInvoiceEmail(@PathVariable("invoiceId") Long invoiceId) {
        emailService.sendInvoiceEmail(invoiceId);
        return ResponseEntity.accepted().build();
    }
}