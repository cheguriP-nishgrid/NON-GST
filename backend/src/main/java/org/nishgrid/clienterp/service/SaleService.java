package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import jakarta.transaction.Transactional;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.nishgrid.clienterp.dto.*;
import org.nishgrid.clienterp.event.SaleAuditEvent;
import org.nishgrid.clienterp.exception.ResourceNotFoundException;
import org.nishgrid.clienterp.model.*;
import org.nishgrid.clienterp.repository.CustomerRepository;
import org.nishgrid.clienterp.repository.Gstr1ItemRepository;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.Year;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class SaleService {

    @Autowired
    private SalesInvoiceRepository salesInvoiceRepository;
    @Autowired
    private CustomerRepository customerRepository;
    @Autowired
    private Gstr1ItemRepository gstr1ItemRepository;
    @Autowired
    private ApplicationEventPublisher eventPublisher;

    private static final int STANDARD_SCALE = 2;
    private static final RoundingMode STANDARD_ROUNDING = RoundingMode.HALF_UP;
    private static final BigDecimal HUNDRED = new BigDecimal("100");
    private static final BigDecimal TWO = new BigDecimal("2");
    private static final String BUSINESS_STATE = "BIHAR";

    @Transactional
    public SalesInvoice saveFullSale(SaleRequestDTO request) {
        Customer customer = customerRepository.findByMobile(request.getCustomerMobile())
                .orElseGet(() -> createNewCustomer(request));
        SalesInvoice invoice = new SalesInvoice();
        invoice.setCustomer(customer);
        invoice.setInvoiceNo(generateNextInvoiceNumber());
        invoice.setInvoiceDate(LocalDate.now());
        invoice.setCreatedAt(LocalDate.now());
        invoice.setRemarks(request.getRemarks());
        invoice.setStatus("PENDING");
        if ("Other".equalsIgnoreCase(request.getPaymentMode()) && request.getOtherPaymentMode() != null) {
            invoice.setPaymentMode(request.getOtherPaymentMode());
        } else {
            invoice.setPaymentMode(request.getPaymentMode());
        }
        request.getItems().forEach(dto -> {
            SalesItem item = new SalesItem();
            item.setItemName(dto.getItemName());
            item.setHsnCode(dto.getHsnCode());
            item.setPurity(dto.getPurity());
            item.setGrossWeight(dto.getGrossWeight());
            item.setNetWeight(dto.getNetWeight());
            item.setRatePerGram(dto.getRatePerGram());
            BigDecimal netWeight = BigDecimal.valueOf(Optional.ofNullable(dto.getNetWeight()).orElse(0.0));
            BigDecimal rate = Optional.ofNullable(dto.getRatePerGram()).orElse(BigDecimal.ZERO);
            BigDecimal makingChargePercent = Optional.ofNullable(dto.getMakingCharge()).orElse(BigDecimal.ZERO);
            BigDecimal basePrice = netWeight.multiply(rate);
            BigDecimal makingChargeAmount = basePrice.multiply(makingChargePercent)
                    .divide(HUNDRED, STANDARD_SCALE, STANDARD_ROUNDING);
            BigDecimal itemTotalPrice = basePrice.add(makingChargeAmount);
            item.setMakingCharge(makingChargeAmount);
            item.setTotalPrice(itemTotalPrice.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
            invoice.addSalesItem(item);
        });
        calculateAndSetInvoiceTotals(invoice, request.getDiscount(), request.getGstPercent(), request.getCustomerState());
        if (invoice.getPaidAmount() == null) {
            invoice.setPaidAmount(BigDecimal.ZERO);
        }
        recalcDueAmount(invoice);

        SalesInvoice savedInvoice = salesInvoiceRepository.save(invoice);

        eventPublisher.publishEvent(new SaleAuditEvent("CREATED", null, savedInvoice));

        BigDecimal totalTaxableValueForInvoice = savedInvoice.getTotalAmount().subtract(savedInvoice.getDiscount());

        for (SalesItem item : savedInvoice.getSalesItems()) {
            Gstr1Item gstr1 = new Gstr1Item();
            gstr1.setSalesInvoice(savedInvoice);
            gstr1.setCustomerGstin(savedInvoice.getCustomer().getGstin());
            gstr1.setInvoiceDate(savedInvoice.getInvoiceDate());
            gstr1.setItemHsn(item.getHsnCode());

            BigDecimal itemTaxableValue = item.getTotalPrice();
            gstr1.setTaxableValue(itemTaxableValue.doubleValue());
            gstr1.setGstRate(savedInvoice.getGstPercent().doubleValue());

            if (totalTaxableValueForInvoice.compareTo(BigDecimal.ZERO) != 0) {
                BigDecimal itemContributionRatio = itemTaxableValue.divide(totalTaxableValueForInvoice, 4, RoundingMode.HALF_UP);
                BigDecimal itemCgst = savedInvoice.getCgst().multiply(itemContributionRatio);
                BigDecimal itemSgst = savedInvoice.getSgst().multiply(itemContributionRatio);
                BigDecimal itemIgst = savedInvoice.getIgst().multiply(itemContributionRatio);
                gstr1.setCgstAmount(itemCgst.doubleValue());
                gstr1.setSgstAmount(itemSgst.doubleValue());
                gstr1.setIgstAmount(itemIgst.doubleValue());
            } else {
                gstr1.setCgstAmount(0.0);
                gstr1.setSgstAmount(0.0);
                gstr1.setIgstAmount(0.0);
            }

            gstr1.setExportMonth(String.format("%d-%02d", savedInvoice.getInvoiceDate().getYear(), savedInvoice.getInvoiceDate().getMonthValue()));
            gstr1ItemRepository.save(gstr1);
        }

        return savedInvoice;
    }

    @Transactional
    public SalesInvoice addPayment(Long invoiceId, PaymentRequestDTO paymentDto) {
        SalesInvoice invoice = salesInvoiceRepository.findById(invoiceId)
                .orElseThrow(() -> new EntityNotFoundException("Invoice not found with id: " + invoiceId));
        if ("PAID".equalsIgnoreCase(invoice.getStatus()) || "CANCELLED".equalsIgnoreCase(invoice.getStatus())) {
            throw new IllegalStateException("Invoice is already fully settled or cancelled.");
        }
        BigDecimal paymentAmount = safe(paymentDto.getAmount());
        if (paymentAmount.compareTo(BigDecimal.ZERO) <= 0) {
            throw new IllegalArgumentException("Payment amount must be positive.");
        }
        BigDecimal totalPayable = safe(invoice.getNetAmount());
        BigDecimal alreadyPaid = safe(invoice.getPaidAmount());
        BigDecimal remainingDue = totalPayable.subtract(alreadyPaid);
        if (remainingDue.compareTo(BigDecimal.ZERO) < 0) {
            remainingDue = BigDecimal.ZERO;
        }
        if (paymentAmount.compareTo(remainingDue) > 0) {
            throw new IllegalArgumentException("Payment of " + paymentAmount + " exceeds the remaining due amount of " + remainingDue);
        }
        PaymentTransaction transaction = new PaymentTransaction();
        transaction.setAmount(paymentAmount);
        transaction.setPaymentDate(Optional.ofNullable(paymentDto.getPaymentDate()).orElse(LocalDate.now()));
        transaction.setPaymentMode(paymentDto.getMode());
        transaction.setReferenceNo(paymentDto.getReferenceNo());
        transaction.setReceivedBy(paymentDto.getReceivedBy());
        invoice.addPaymentTransaction(transaction);
        BigDecimal newPaidAmount = alreadyPaid.add(paymentAmount);
        invoice.setPaidAmount(newPaidAmount.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
        recalcDueAmount(invoice);
        if (invoice.getDueAmount().compareTo(BigDecimal.ZERO) == 0) {
            invoice.setStatus("PAID");
        } else {
            invoice.setStatus("PARTIALLY PAID");
        }
        return salesInvoiceRepository.save(invoice);
    }

    @Transactional
    public SalesInvoice updateSale(Long id, SaleUpdateDTO updateDto) {
        SalesInvoice invoice = salesInvoiceRepository.findById(id)
                .orElseThrow(() -> new EntityNotFoundException("Invoice not found with id: " + id));

        Map<String, Object> oldState = new HashMap<>();
        oldState.put("status", invoice.getStatus());
        oldState.put("remarks", invoice.getRemarks());

        if (updateDto.getInvoiceDate() != null) {
            invoice.setInvoiceDate(updateDto.getInvoiceDate());
        }
        if (updateDto.getPaymentMode() != null && !updateDto.getPaymentMode().isBlank()) {
            invoice.setPaymentMode(updateDto.getPaymentMode());
        }
        if (updateDto.getRemarks() != null) {
            invoice.setRemarks(updateDto.getRemarks());
        }
        if (updateDto.getStatus() != null && !updateDto.getStatus().isBlank()) {
            if (("PAID".equalsIgnoreCase(invoice.getStatus()) || "PARTIALLY PAID".equalsIgnoreCase(invoice.getStatus())) &&
                    !("CANCELLED".equalsIgnoreCase(updateDto.getStatus()))) {
                throw new IllegalStateException("Cannot manually change status of a paid or partially paid invoice, except to cancel.");
            }
            if ("CANCELLED".equalsIgnoreCase(updateDto.getStatus())) {
                invoice.setStatus("CANCELLED");
                invoice.setPaidAmount(BigDecimal.ZERO);
                recalcDueAmount(invoice);
            } else {
                invoice.setStatus(updateDto.getStatus());
            }
        }
        if (updateDto.getItems() != null && !updateDto.getItems().isEmpty()) {
            List<Gstr1Item> existingGstr1Items = gstr1ItemRepository.findBySalesInvoiceInvoiceId(id);
            if (!existingGstr1Items.isEmpty()) {
                gstr1ItemRepository.deleteAll(existingGstr1Items);
            }

            invoice.getSalesItems().clear();
            updateDto.getItems().forEach(dto -> {
                SalesItem item = new SalesItem();
                item.setItemName(dto.getItemName());
                item.setHsnCode(dto.getHsnCode());
                item.setPurity(dto.getPurity());
                item.setGrossWeight(dto.getGrossWeight());
                item.setNetWeight(dto.getNetWeight());
                item.setRatePerGram(dto.getRatePerGram());
                BigDecimal netWeight = BigDecimal.valueOf(Optional.ofNullable(dto.getNetWeight()).orElse(0.0));
                BigDecimal rate = Optional.ofNullable(dto.getRatePerGram()).orElse(BigDecimal.ZERO);
                BigDecimal makingChargePercent = Optional.ofNullable(dto.getMakingCharge()).orElse(BigDecimal.ZERO);
                BigDecimal basePrice = netWeight.multiply(rate);
                BigDecimal makingChargeAmount = basePrice.multiply(makingChargePercent)
                        .divide(HUNDRED, STANDARD_SCALE, STANDARD_ROUNDING);
                BigDecimal itemTotalPrice = basePrice.add(makingChargeAmount);
                item.setMakingCharge(makingChargeAmount);
                item.setTotalPrice(itemTotalPrice.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
                invoice.addSalesItem(item);
            });
            calculateAndSetInvoiceTotals(invoice, updateDto.getDiscount(), updateDto.getGstPercent(), updateDto.getCustomerState());
        }
        recalcDueAmount(invoice);
        if (invoice.getDueAmount().compareTo(BigDecimal.ZERO) == 0) {
            invoice.setStatus("PAID");
        } else if (invoice.getPaidAmount().compareTo(BigDecimal.ZERO) > 0) {
            invoice.setStatus("PARTIALLY PAID");
        } else {
            if (invoice.getStatus() == null || invoice.getStatus().isBlank()) {
                invoice.setStatus("PENDING");
            }
        }

        SalesInvoice updatedInvoice = salesInvoiceRepository.save(invoice);

        if (updateDto.getItems() != null && !updateDto.getItems().isEmpty()) {
            BigDecimal totalTaxableValueForInvoice = updatedInvoice.getTotalAmount().subtract(updatedInvoice.getDiscount());
            for (SalesItem item : updatedInvoice.getSalesItems()) {
                Gstr1Item gstr1 = new Gstr1Item();
                gstr1.setSalesInvoice(updatedInvoice);
                gstr1.setCustomerGstin(updatedInvoice.getCustomer().getGstin());
                gstr1.setInvoiceDate(updatedInvoice.getInvoiceDate());
                gstr1.setItemHsn(item.getHsnCode());
                BigDecimal itemTaxableValue = item.getTotalPrice();
                gstr1.setTaxableValue(itemTaxableValue.doubleValue());
                gstr1.setGstRate(updatedInvoice.getGstPercent().doubleValue());
                if (totalTaxableValueForInvoice.compareTo(BigDecimal.ZERO) != 0) {
                    BigDecimal itemContributionRatio = itemTaxableValue.divide(totalTaxableValueForInvoice, 4, RoundingMode.HALF_UP);
                    BigDecimal itemCgst = updatedInvoice.getCgst().multiply(itemContributionRatio);
                    BigDecimal itemSgst = updatedInvoice.getSgst().multiply(itemContributionRatio);
                    BigDecimal itemIgst = updatedInvoice.getIgst().multiply(itemContributionRatio);
                    gstr1.setCgstAmount(itemCgst.doubleValue());
                    gstr1.setSgstAmount(itemSgst.doubleValue());
                    gstr1.setIgstAmount(itemIgst.doubleValue());
                } else {
                    gstr1.setCgstAmount(0.0);
                    gstr1.setSgstAmount(0.0);
                    gstr1.setIgstAmount(0.0);
                }
                gstr1.setExportMonth(String.format("%d-%02d", updatedInvoice.getInvoiceDate().getYear(), updatedInvoice.getInvoiceDate().getMonthValue()));
                gstr1ItemRepository.save(gstr1);
            }
        }

        eventPublisher.publishEvent(new SaleAuditEvent("UPDATED", oldState, updatedInvoice));

        return updatedInvoice;
    }

    private void calculateAndSetInvoiceTotals(SalesInvoice invoice, BigDecimal discountPercent, BigDecimal gstPercent, String customerState) {
        discountPercent = Optional.ofNullable(discountPercent).orElse(BigDecimal.ZERO);
        gstPercent = Optional.ofNullable(gstPercent).orElse(BigDecimal.ZERO);
        invoice.setGstPercent(gstPercent);
        BigDecimal totalAmount = invoice.getSalesItems().stream()
                .map(item -> safe(item.getTotalPrice()))
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        invoice.setTotalAmount(totalAmount.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
        BigDecimal discountAmount = totalAmount.multiply(discountPercent)
                .divide(HUNDRED, STANDARD_SCALE, STANDARD_ROUNDING);
        invoice.setDiscount(discountAmount.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
        BigDecimal taxableAmount = totalAmount.subtract(discountAmount);
        if (taxableAmount.compareTo(BigDecimal.ZERO) < 0) {
            taxableAmount = BigDecimal.ZERO;
        }
        BigDecimal gstAmount = taxableAmount.multiply(gstPercent)
                .divide(HUNDRED, STANDARD_SCALE, STANDARD_ROUNDING);
        invoice.setGstAmount(gstAmount.setScale(STANDARD_SCALE, STANDARD_ROUNDING));

        // MODIFIED LOGIC: Always calculate CGST and SGST, never IGST.
        BigDecimal cgst = gstAmount.divide(TWO, STANDARD_SCALE, STANDARD_ROUNDING);
        BigDecimal sgst = gstAmount.subtract(cgst);
        invoice.setCgst(cgst.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
        invoice.setSgst(sgst.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
        invoice.setIgst(BigDecimal.ZERO);

        BigDecimal grandTotal = taxableAmount.add(gstAmount);
        BigDecimal roundedAmount = grandTotal.setScale(0, RoundingMode.HALF_UP);
        BigDecimal roundOff = roundedAmount.subtract(grandTotal);
        invoice.setNetAmount(roundedAmount.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
        invoice.setRoundOff(roundOff.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
        invoice.setTotalAmount(safe(invoice.getTotalAmount()));
        invoice.setDiscount(safe(invoice.getDiscount()));
        invoice.setGstAmount(safe(invoice.getGstAmount()));
        invoice.setCgst(safe(invoice.getCgst()));
        invoice.setSgst(safe(invoice.getSgst()));
        invoice.setIgst(safe(invoice.getIgst()));
        invoice.setNetAmount(safe(invoice.getNetAmount()));
        invoice.setRoundOff(safe(invoice.getRoundOff()));
        if (invoice.getPaidAmount() == null) {
            invoice.setPaidAmount(BigDecimal.ZERO);
        } else {
            invoice.setPaidAmount(invoice.getPaidAmount().setScale(STANDARD_SCALE, STANDARD_ROUNDING));
        }
    }

    private void recalcDueAmount(SalesInvoice invoice) {
        BigDecimal net = safe(invoice.getNetAmount());
        BigDecimal paid = safe(invoice.getPaidAmount());
        BigDecimal due = net.subtract(paid);
        if (due.compareTo(BigDecimal.ZERO) < 0) {
            due = BigDecimal.ZERO;
        }
        invoice.setDueAmount(due.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
    }

    private Customer createNewCustomer(SaleRequestDTO request) {
        Customer newCustomer = new Customer();
        newCustomer.setName(request.getCustomerName());
        newCustomer.setMobile(request.getCustomerMobile());
        newCustomer.setEmail(request.getCustomerEmail());
        newCustomer.setAddress(request.getCustomerAddress());
        newCustomer.setGstin(request.getCustomerGstin());
        newCustomer.setCreatedAt(LocalDate.now());
        return customerRepository.save(newCustomer);
    }

    public SalesListResponse getSalesByDateRange(LocalDate startDate, LocalDate endDate) {
        List<SalesInvoice> invoices = salesInvoiceRepository.findByInvoiceDateBetweenAndStatusOrderByInvoiceDateDesc(startDate, endDate, "PAID");
        List<SalesRecordDto> salesRecords = invoices.stream()
                .peek(this::recalcDueAmount)
                .map(this::convertToSaleRecordDto)
                .collect(Collectors.toList());
        BigDecimal totalSales = invoices.stream()
                .map(inv -> safe(inv.getPaidAmount()))
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        return new SalesListResponse(salesRecords, totalSales);
    }

    public byte[] exportSalesToExcel(LocalDate startDate, LocalDate endDate) throws IOException {
        List<SalesInvoice> invoices = salesInvoiceRepository.findByInvoiceDateBetweenAndStatusOrderByInvoiceDateDesc(startDate, endDate, "PAID");
        try (Workbook workbook = new XSSFWorkbook()) {
            Sheet sheet = workbook.createSheet("Paid Sales Data");
            CellStyle headerStyle = workbook.createCellStyle();
            Font font = workbook.createFont();
            font.setBold(true);
            headerStyle.setFont(font);
            String[] headers = {"Invoice No", "Date", "Customer Name", "Total Amount", "Discount", "CGST", "SGST", "IGST", "GST Amount", "Round Off", "Net Amount", "Paid Amount", "Due Amount"};
            Row headerRow = sheet.createRow(0);
            for (int i = 0; i < headers.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(headers[i]);
                cell.setCellStyle(headerStyle);
            }
            int rowNum = 1;
            for (SalesInvoice invoice : invoices) {
                recalcDueAmount(invoice);
                Row row = sheet.createRow(rowNum++);
                row.createCell(0).setCellValue(Optional.ofNullable(invoice.getInvoiceNo()).orElse(""));
                row.createCell(1).setCellValue(invoice.getInvoiceDate() != null ? invoice.getInvoiceDate().toString() : "");
                row.createCell(2).setCellValue(invoice.getCustomer() != null ? Optional.ofNullable(invoice.getCustomer().getName()).orElse("") : "");
                row.createCell(3).setCellValue(safeDouble(invoice.getTotalAmount()));
                row.createCell(4).setCellValue(safeDouble(invoice.getDiscount()));
                row.createCell(5).setCellValue(safeDouble(invoice.getCgst()));
                row.createCell(6).setCellValue(safeDouble(invoice.getSgst()));
                row.createCell(7).setCellValue(safeDouble(invoice.getIgst()));
                row.createCell(8).setCellValue(safeDouble(invoice.getGstAmount()));
                row.createCell(9).setCellValue(safeDouble(invoice.getRoundOff()));
                row.createCell(10).setCellValue(safeDouble(invoice.getNetAmount()));
                row.createCell(11).setCellValue(safeDouble(invoice.getPaidAmount()));
                row.createCell(12).setCellValue(safeDouble(invoice.getDueAmount()));
            }
            for (int i = 0; i < headers.length; i++) {
                sheet.autoSizeColumn(i);
            }
            try (ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
                workbook.write(baos);
                return baos.toByteArray();
            }
        }
    }

    @Transactional
    public List<SalesItemSelectionDTO> getItemsForInvoice(Long invoiceId) {
        SalesInvoice invoice = salesInvoiceRepository.findById(invoiceId)
                .orElseThrow(() -> new ResourceNotFoundException("Invoice not found with id: " + invoiceId));

        return invoice.getSalesItems().stream()
                .map(item -> new SalesItemSelectionDTO(item.getSalesItemId(), item.getItemName()))
                .collect(Collectors.toList());
    }

    public String getNextInvoiceNumber() {
        return generateNextInvoiceNumber();
    }

    private synchronized String generateNextInvoiceNumber() {
        Pageable pageRequest = PageRequest.of(0, 1, Sort.by("invoiceId").descending());
        List<String> latestInvoices = salesInvoiceRepository.findInvoiceNumbers(pageRequest);
        String latestInvoiceNo = latestInvoices.isEmpty() ? null : latestInvoices.get(0);
        int currentYear = Year.now().getValue();
        int nextId = 1;
        if (latestInvoiceNo != null && latestInvoiceNo.startsWith("INV-" + currentYear)) {
            try {
                String[] parts = latestInvoiceNo.split("-");
                if (parts.length > 2) {
                    int lastId = Integer.parseInt(parts[2]);
                    nextId = lastId + 1;
                }
            } catch (Exception ignored) {
                nextId = 1;
            }
        }
        return String.format("INV-%d-%06d", currentYear, nextId);
    }

    private SalesRecordDto convertToSaleRecordDto(SalesInvoice invoice) {
        SalesRecordDto dto = new SalesRecordDto();
        dto.setId(invoice.getInvoiceId());
        dto.setInvoiceNo(invoice.getInvoiceNo());
        dto.setInvoiceDate(invoice.getInvoiceDate());
        dto.setCustomerName(invoice.getCustomer() != null ? invoice.getCustomer().getName() : "");
        dto.setNetAmount(safe(invoice.getNetAmount()));
        dto.setPaidAmount(safe(invoice.getPaidAmount()));
        dto.setDueAmount(safe(invoice.getDueAmount()));
        return dto;
    }

    public List<InvoiceRowDTO> getAllInvoicesAsDTOs() {
        List<SalesInvoice> invoices = salesInvoiceRepository.findAll(Sort.by(Sort.Direction.DESC, "invoiceId"));
        return invoices.stream()
                .peek(this::recalcDueAmount)
                .map(this::convertToDto)
                .collect(Collectors.toList());
    }

    public List<InvoiceRowDTO> searchInvoicesAsDTOs(String searchTerm) {
        if (searchTerm == null || searchTerm.trim().isEmpty()) {
            return getAllInvoicesAsDTOs();
        }
        List<SalesInvoice> invoices = salesInvoiceRepository.searchInvoices(searchTerm.trim());
        return invoices.stream()
                .peek(this::recalcDueAmount)
                .map(this::convertToDto)
                .collect(Collectors.toList());
    }

    private InvoiceRowDTO convertToDto(SalesInvoice invoice) {
        recalcDueAmount(invoice);
        InvoiceRowDTO dto = new InvoiceRowDTO();
        dto.setId(invoice.getInvoiceId());
        dto.setInvoiceNo(invoice.getInvoiceNo());
        if (invoice.getCustomer() != null) {
            dto.setCustomerName(invoice.getCustomer().getName());
        }
        dto.setInvoiceDate(invoice.getInvoiceDate());
        dto.setSalesType(invoice.getSalesType());
        dto.setPaymentMode(invoice.getPaymentMode());
        dto.setTotalAmount(invoice.getTotalAmount());
        dto.setNetAmount(invoice.getNetAmount());
        dto.setStatus(invoice.getStatus());
        dto.setPaidAmount(invoice.getPaidAmount());
        dto.setDueAmount(invoice.getDueAmount());
        return dto;
    }

    public List<SalesInvoice> getAllInvoices() {
        List<SalesInvoice> invoices = salesInvoiceRepository.findAll(Sort.by(Sort.Direction.DESC, "invoiceId"));
        invoices.forEach(this::recalcDueAmount);
        return invoices;
    }

    public List<SalesInvoice> searchInvoices(String searchTerm) {
        if (searchTerm == null || searchTerm.trim().isEmpty()) {
            return getAllInvoices();
        }
        List<SalesInvoice> invoices = salesInvoiceRepository.searchInvoices(searchTerm.trim());
        invoices.forEach(this::recalcDueAmount);
        return invoices;
    }

    private BigDecimal safe(BigDecimal value) {
        return Optional.ofNullable(value).orElse(BigDecimal.ZERO);
    }

    private double safeDouble(BigDecimal value) {
        return safe(value).doubleValue();
    }
}