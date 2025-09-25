package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import jakarta.transaction.Transactional;
import org.nishgrid.clienterp.dto.ReturnRequestDTO;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.model.SalesItem;
import org.nishgrid.clienterp.model.SalesReturn;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.nishgrid.clienterp.repository.SalesItemRepository;
import org.nishgrid.clienterp.repository.SalesReturnRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;

@Service
public class ReturnService {

    @Autowired private SalesReturnRepository salesReturnRepository;
    @Autowired private SalesInvoiceRepository salesInvoiceRepository;
    @Autowired private SalesItemRepository salesItemRepository;

    @Transactional
    public SalesReturn processReturn(ReturnRequestDTO dto) {
        SalesInvoice invoice = salesInvoiceRepository.findById(dto.getInvoiceId())
                .orElseThrow(() -> new EntityNotFoundException("Invoice not found with ID: " + dto.getInvoiceId()));

        if (!"Paid".equalsIgnoreCase(invoice.getStatus())) {
            throw new IllegalStateException("Returns are allowed only for fully paid invoices.");
        }

        SalesItem item = salesItemRepository.findById(dto.getSalesItemId())
                .orElseThrow(() -> new EntityNotFoundException("Sales Item not found with ID: " + dto.getSalesItemId()));

        if (!item.getInvoice().getInvoiceId().equals(invoice.getInvoiceId())) {
            throw new IllegalArgumentException("Item does not belong to the specified invoice.");
        }

        boolean alreadyReturned = salesReturnRepository.existsBySalesItem_SalesItemId(item.getSalesItemId());
        if (alreadyReturned) {
            throw new IllegalStateException("This item has already been returned.");
        }

        // Convert safely
        BigDecimal returnAmount = BigDecimal.valueOf(dto.getReturnAmount());

        // Update invoice amounts
        BigDecimal newPaidAmount = invoice.getPaidAmount().subtract(returnAmount);
        if (newPaidAmount.compareTo(BigDecimal.ZERO) < 0) {
            throw new IllegalStateException("Return amount exceeds paid amount.");
        }

        BigDecimal newDueAmount = invoice.getNetAmount().subtract(newPaidAmount);

        invoice.setPaidAmount(newPaidAmount);
        invoice.setDueAmount(newDueAmount);

        if (newPaidAmount.compareTo(invoice.getNetAmount()) < 0) {
            invoice.setStatus("Partially Paid");
        }
        if (newPaidAmount.compareTo(BigDecimal.ZERO) == 0) {
            invoice.setStatus("Refunded");
        }

        // Save return record
        SalesReturn salesReturn = new SalesReturn();
        salesReturn.setSalesInvoice(invoice);
        salesReturn.setSalesItem(item);
        salesReturn.setReturnDate(dto.getReturnDate());
        salesReturn.setReturnReason(dto.getReturnReason());
        salesReturn.setQuantity(dto.getQuantity());
        salesReturn.setReturnAmount(returnAmount);
        salesReturn.setRefundMode(dto.getRefundMode());
        salesReturn.setHandledBy(dto.getHandledBy());

        return salesReturnRepository.save(salesReturn);
    }
}
