package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import jakarta.transaction.Transactional;
import org.nishgrid.clienterp.dto.ExchangeRequestDTO;
import org.nishgrid.clienterp.model.Customer;
import org.nishgrid.clienterp.model.SalesExchange;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.model.SalesItem;
import org.nishgrid.clienterp.repository.CustomerRepository;
import org.nishgrid.clienterp.repository.SalesExchangeRepository;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.nishgrid.clienterp.repository.SalesItemRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class ExchangeService {

    @Autowired private SalesExchangeRepository exchangeRepository;
    @Autowired private SalesInvoiceRepository invoiceRepository;
    @Autowired private SalesItemRepository itemRepository;
    @Autowired private CustomerRepository customerRepository;

    @Transactional
    public SalesExchange processExchange(ExchangeRequestDTO dto) {
        // 1. Find all related entities
        SalesInvoice invoice = invoiceRepository.findById(dto.getOriginalInvoiceId())
                .orElseThrow(() -> new EntityNotFoundException("Original Invoice not found with ID: " + dto.getOriginalInvoiceId()));

        SalesItem returnedItem = itemRepository.findById(dto.getReturnItemId())
                .orElseThrow(() -> new EntityNotFoundException("Item to be returned not found with ID: " + dto.getReturnItemId()));

        Customer customer = customerRepository.findById(dto.getCustomerId())
                .orElseThrow(() -> new EntityNotFoundException("Customer not found with ID: " + dto.getCustomerId()));

        // 2. Validate relationships
        if (!returnedItem.getInvoice().getInvoiceId().equals(invoice.getInvoiceId())) {
            throw new IllegalArgumentException("Returned item does not belong to the specified original invoice.");
        }
        // Note: A check for newItemId against a master product table would also go here.

        // 3. Create and populate the new SalesExchange entity
        SalesExchange exchange = new SalesExchange();
        exchange.setOriginalInvoice(invoice);
        exchange.setReturnedItem(returnedItem);
        exchange.setNewItemId(dto.getNewItemId());
        exchange.setDifferenceAmount(dto.getDifferenceAmount());
        exchange.setExchangeDate(dto.getExchangeDate().atStartOfDay()); // Convert LocalDate to LocalDateTime
        exchange.setCustomer(customer);
        exchange.setRemarks(dto.getRemarks());
        exchange.setHandledBy(dto.getHandledBy());

        // 4. (Optional) Update status on original entities
        // For example, you might have a status field on SalesItem to mark it as "Exchanged".
        invoice.setStatus("Partially Exchanged");
        invoiceRepository.save(invoice);

        // 5. Save the new exchange record
        return exchangeRepository.save(exchange);
    }
}