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

@Service
public class ReturnService {

    @Autowired private SalesReturnRepository salesReturnRepository;
    @Autowired private SalesInvoiceRepository salesInvoiceRepository;
    @Autowired private SalesItemRepository salesItemRepository;

    @Transactional
    public SalesReturn processReturn(ReturnRequestDTO dto) {
        // 1. Find the parent entities
        SalesInvoice invoice = salesInvoiceRepository.findById(dto.getInvoiceId())
                .orElseThrow(() -> new EntityNotFoundException("Invoice not found with ID: " + dto.getInvoiceId()));

        SalesItem item = salesItemRepository.findById(dto.getSalesItemId())
                .orElseThrow(() -> new EntityNotFoundException("Sales Item not found with ID: " + dto.getSalesItemId()));

        // Optional: Add more business logic validation here.
        // e.g., check if the item belongs to the given invoice.
        if (!item.getInvoice().getInvoiceId().equals(invoice.getInvoiceId())) {
            throw new IllegalArgumentException("Item does not belong to the specified invoice.");
        }

        // 2. Create and populate the new SalesReturn entity
        SalesReturn salesReturn = new SalesReturn();
        salesReturn.setSalesInvoice(invoice);
        salesReturn.setSalesItem(item);
        salesReturn.setReturnDate(dto.getReturnDate());
        salesReturn.setReturnReason(dto.getReturnReason());
        salesReturn.setQuantity(dto.getQuantity());
        salesReturn.setReturnAmount(dto.getReturnAmount());
        salesReturn.setRefundMode(dto.getRefundMode());
        salesReturn.setHandledBy(dto.getHandledBy());

        // 3. (Optional but recommended) Update the original invoice status
        invoice.setStatus("Partially Returned");
        salesInvoiceRepository.save(invoice);

        // 4. Save the new return record and return it
        return salesReturnRepository.save(salesReturn);
    }
}