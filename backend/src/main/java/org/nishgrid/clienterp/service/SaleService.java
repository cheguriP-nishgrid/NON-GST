package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import org.springframework.transaction.annotation.Transactional;
import org.nishgrid.clienterp.dto.SaleRequestDTO;
import org.nishgrid.clienterp.dto.SaleUpdateDTO;
import org.nishgrid.clienterp.event.SaleAuditEvent;
import org.nishgrid.clienterp.model.*;
import org.nishgrid.clienterp.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class SaleService {

    @Autowired private CustomerRepository customerRepository;
    @Autowired private SalesInvoiceRepository invoiceRepository;
    @Autowired private SalesItemRepository itemRepository;
    @Autowired private PaymentReceivedRepository paymentRepository;
    @Autowired private ApplicationEventPublisher eventPublisher;
    @Autowired private Gstr1ItemRepository gstr1ItemRepository;

    @Transactional
    public SalesInvoice saveFullSale(SaleRequestDTO dto) {
        Customer customer = new Customer();
        customer.setName(dto.getCustomerName());
        customer.setMobile(dto.getCustomerMobile());
        customer.setEmail(dto.getCustomerEmail());
        customer.setAddress(dto.getCustomerAddress());
        customer.setGstin(dto.getCustomerGstin());
        customer.setCreatedAt(dto.getCustomerCreatedAt());

        SalesInvoice invoice = new SalesInvoice();
        invoice.setCustomer(customer);
        invoice.setInvoiceNo(dto.getInvoiceNo());
        invoice.setInvoiceDate(dto.getInvoiceDate());
        invoice.setSalesType(dto.getSalesType());
        invoice.setPaymentMode(dto.getPaymentMode());
        invoice.setTotalAmount(dto.getTotalAmount());
        invoice.setDiscount(dto.getDiscount());
        invoice.setGstPercent(dto.getGstPercent());
        invoice.setGstAmount(dto.getGstAmount());
        invoice.setCgst(dto.getCgst());
        invoice.setSgst(dto.getSgst());
        invoice.setNetAmount(dto.getNetAmount());
        invoice.setStatus(dto.getStatus());
        invoice.setRemarks(dto.getRemarks());
        invoice.setCreatedBy(dto.getCreatedBy());
        invoice.setCreatedAt(dto.getCreatedAt());

        for (SaleRequestDTO.SalesItemDTO itemDTO : dto.getItems()) {
            SalesItem item = new SalesItem();
            item.setItemId(itemDTO.getItemId() != null ? itemDTO.getItemId().toString() : null);
            item.setItemName(itemDTO.getItemName());
            item.setHsnCode(itemDTO.getHsnCode());
            item.setPurity(itemDTO.getPurity());
            item.setGrossWeight(itemDTO.getGrossWeight());
            item.setNetWeight(itemDTO.getNetWeight());
            item.setWastagePercent(itemDTO.getWastagePercent());
            item.setRatePerGram(itemDTO.getRatePerGram());
            item.setMakingCharge(itemDTO.getMakingCharge());
            item.setTotalPrice(itemDTO.getTotalPrice());
            item.setTaxAmount(itemDTO.getTaxAmount());
            item.setInvoice(invoice);
            invoice.getSalesItems().add(item);
        }

        SalesInvoice savedInvoice = invoiceRepository.save(invoice);

        eventPublisher.publishEvent(new SaleAuditEvent("CREATED", null, savedInvoice));

        for (SalesItem item : savedInvoice.getSalesItems()) {
            Gstr1Item gstr1 = new Gstr1Item();
            gstr1.setSalesInvoice(savedInvoice);
            gstr1.setCustomerGstin(savedInvoice.getCustomer().getGstin());
            gstr1.setInvoiceDate(savedInvoice.getInvoiceDate());
            gstr1.setItemHsn(item.getHsnCode());
            double taxableValue = item.getTotalPrice() - item.getTaxAmount();
            gstr1.setTaxableValue(taxableValue);
            gstr1.setGstRate(savedInvoice.getGstPercent());
            gstr1.setCgstAmount(item.getTaxAmount() / 2);
            gstr1.setSgstAmount(item.getTaxAmount() / 2);
            gstr1.setIgstAmount(0.0);
            gstr1.setExportMonth(String.format("%d-%02d", savedInvoice.getInvoiceDate().getYear(), savedInvoice.getInvoiceDate().getMonthValue()));
            gstr1ItemRepository.save(gstr1);
        }

        if (dto.getPayments() != null) {
            List<PaymentReceived> paymentsToSave = new ArrayList<>();
            for (SaleRequestDTO.PaymentDTO paymentDTO : dto.getPayments()) {
                PaymentReceived payment = new PaymentReceived();
                payment.setPaymentDate(paymentDTO.getPaymentDate());
                payment.setAmount(paymentDTO.getAmount());
                payment.setMode(paymentDTO.getMode());
                payment.setReferenceNo(paymentDTO.getReferenceNo());
                payment.setReceivedBy(paymentDTO.getReceivedBy());
                payment.setInvoice(savedInvoice);
                paymentsToSave.add(payment);
            }
            paymentRepository.saveAll(paymentsToSave);
        }

        return savedInvoice;
    }

    @Transactional
    public SalesInvoice updateSale(Long invoiceId, SaleUpdateDTO updateDto) {
        SalesInvoice invoiceToUpdate = invoiceRepository.findById(invoiceId)
                .orElseThrow(() -> new EntityNotFoundException("Invoice not found with ID: " + invoiceId));

        Map<String, Object> oldState = new HashMap<>();
        oldState.put("status", invoiceToUpdate.getStatus());
        oldState.put("remarks", invoiceToUpdate.getRemarks());

        invoiceToUpdate.setStatus(updateDto.getStatus());
        invoiceToUpdate.setRemarks(updateDto.getRemarks());

        SalesInvoice updatedInvoice = invoiceRepository.save(invoiceToUpdate);

        eventPublisher.publishEvent(new SaleAuditEvent("UPDATED", oldState, updatedInvoice));

        return updatedInvoice;
    }

    public List<SalesInvoice> getAllInvoices() {
        return invoiceRepository.findAll();
    }

    public List<SalesInvoice> searchInvoices(String keyword) {
        return invoiceRepository.searchByInvoiceNoOrCustomerName(keyword);
    }
}