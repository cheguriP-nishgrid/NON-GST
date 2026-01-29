package org.nishgrid.clienterp.service;

import jakarta.persistence.EntityNotFoundException;
import org.nishgrid.clienterp.dto.ReturnRecordDTO;
import org.nishgrid.clienterp.dto.ReturnRequestDTO;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.model.SalesItem;
import org.nishgrid.clienterp.model.SalesReturn;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.nishgrid.clienterp.repository.SalesItemRepository;
import org.nishgrid.clienterp.repository.SalesReturnRepository;
import org.nishgrid.clienterp.security.AuthContext;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class ReturnService {

    @Autowired
    private SalesReturnRepository salesReturnRepository;
    @Autowired
    private SalesInvoiceRepository salesInvoiceRepository;
    @Autowired
    private SalesItemRepository salesItemRepository;

    private static final int STANDARD_SCALE = 2;
    private static final RoundingMode STANDARD_ROUNDING = RoundingMode.HALF_UP;

    @Transactional
    public SalesReturn processReturn(ReturnRequestDTO dto) {
        Integer clientId = AuthContext.getCurrentClientId();

        // 1. Fetch Invoice and Item, ensuring they belong to the client
        SalesInvoice invoice = salesInvoiceRepository.findByInvoiceIdAndClientId(dto.getInvoiceId(), clientId)
                .orElseThrow(() -> new EntityNotFoundException("Invoice not found with ID: " + dto.getInvoiceId()));

        SalesItem item = (SalesItem) salesItemRepository.findBySalesItemIdAndClientId(dto.getSalesItemId(), clientId)
                .orElseThrow(() -> new EntityNotFoundException("Sales Item not found with ID: " + dto.getSalesItemId()));

        if (!"Paid".equalsIgnoreCase(invoice.getStatus()) && !"Partially Returned".equalsIgnoreCase(invoice.getStatus())) {
            throw new IllegalStateException("Returns are only allowed for fully paid or partially returned invoices.");
        }

        if (!item.getInvoice().getInvoiceId().equals(invoice.getInvoiceId())) {
            throw new IllegalArgumentException("Item does not belong to the specified invoice.");
        }

        // 2. Check returned quantity, filtered by client
        BigDecimal totalReturnedQuantity = salesReturnRepository.findTotalReturnedQuantityBySalesItemId(item.getSalesItemId(), clientId)
                .orElse(BigDecimal.ZERO);
        BigDecimal requestedQuantity = BigDecimal.valueOf(dto.getQuantity());
        BigDecimal originalQuantity = Optional.ofNullable(item.getNetWeight()).map(BigDecimal::valueOf).orElse(BigDecimal.ZERO);

        if (originalQuantity.compareTo(BigDecimal.ZERO) == 0) {
            throw new IllegalArgumentException("Original item quantity (Net Weight) is zero, cannot process return.");
        }

        BigDecimal remainingQuantity = originalQuantity.subtract(totalReturnedQuantity);

        if (requestedQuantity.compareTo(BigDecimal.ZERO) <= 0 || requestedQuantity.compareTo(remainingQuantity) > 0) {
            throw new IllegalArgumentException("Invalid return quantity. Cannot return more than what was sold or already returned.");
        }

        // 3. Calculate return amount
        BigDecimal goldValue = Optional.ofNullable(item.getNetWeight()).map(BigDecimal::valueOf).orElse(BigDecimal.ZERO).multiply(item.getRatePerGram());
        BigDecimal diamondValue = Optional.ofNullable(item.getDiamondCarat()).orElse(BigDecimal.ZERO).multiply(item.getDiamondRate());
        BigDecimal itemBasePrice = goldValue.add(diamondValue);

        BigDecimal calculatedReturnAmount = itemBasePrice
                .divide(originalQuantity, STANDARD_SCALE, STANDARD_ROUNDING)
                .multiply(requestedQuantity);

        // 4. Create SalesReturn entity
        SalesReturn salesReturn = new SalesReturn();
        salesReturn.setClientId(clientId); // CRITICAL: Set Client ID on return
        salesReturn.setSalesInvoice(invoice);
        salesReturn.setSalesItem(item);
        salesReturn.setReturnDate(dto.getReturnDate());
        salesReturn.setReturnReason(dto.getReturnReason());
        salesReturn.setQuantity(requestedQuantity.intValue());
        salesReturn.setReturnAmount(calculatedReturnAmount.setScale(STANDARD_SCALE, STANDARD_ROUNDING));
        salesReturn.setRefundMode(dto.getRefundMode());
        salesReturn.setHandledBy(dto.getHandledBy());

        SalesReturn savedReturn = salesReturnRepository.save(salesReturn);

        // 5. Update invoice status
        updateInvoiceStatusAndAmountsAfterReturn(invoice);

        return savedReturn;
    }

    private void updateInvoiceStatusAndAmountsAfterReturn(SalesInvoice invoice) {
        Integer clientId = AuthContext.getCurrentClientId();
        boolean anyItemPartiallyReturned = false;

        // Note: The total return amount is now fetched using the client ID implicitly via the repository query.
        BigDecimal totalReturnAmountForInvoice = salesReturnRepository.findTotalReturnedAmountByInvoiceId(invoice.getInvoiceId(), clientId).orElse(BigDecimal.ZERO);

        for (SalesItem item : invoice.getSalesItems()) {
            BigDecimal totalReturnedQuantity = salesReturnRepository.findTotalReturnedQuantityBySalesItemId(item.getSalesItemId(), clientId)
                    .orElse(BigDecimal.ZERO);
            if (totalReturnedQuantity.compareTo(BigDecimal.ZERO) > 0) {
                anyItemPartiallyReturned = true;
            }
            BigDecimal originalQuantity = Optional.ofNullable(item.getNetWeight()).map(BigDecimal::valueOf).orElse(BigDecimal.ZERO);
            if (originalQuantity.compareTo(BigDecimal.ZERO) > 0 && totalReturnedQuantity.compareTo(originalQuantity) >= 0) {
            } else if (totalReturnedQuantity.compareTo(BigDecimal.ZERO) > 0) {
                anyItemPartiallyReturned = true;
            }
        }

        if (anyItemPartiallyReturned) {
            invoice.setStatus("Partially Returned");
        } else if (invoice.getDueAmount().compareTo(BigDecimal.ZERO) == 0) {
        }

        salesInvoiceRepository.save(invoice);
    }

    public List<ReturnRecordDTO> findAllReturns() {
        Integer clientId = AuthContext.getCurrentClientId();
        return salesReturnRepository.findAllByClientId(clientId).stream()
                .map(this::convertToReturnRecordDTO)
                .collect(Collectors.toList());
    }

    private ReturnRecordDTO convertToReturnRecordDTO(SalesReturn salesReturn) {
        ReturnRecordDTO dto = new ReturnRecordDTO();
        dto.setInvoiceNo(salesReturn.getSalesInvoice().getInvoiceNo());
        dto.setItemName(salesReturn.getSalesItem().getItemName());
        dto.setReturnDate(salesReturn.getReturnDate());
        dto.setReturnAmount(salesReturn.getReturnAmount());
        dto.setQuantity(salesReturn.getQuantity());
        dto.setReturnReason(salesReturn.getReturnReason());
        dto.setHandledBy(salesReturn.getHandledBy());
        return dto;
    }

    public BigDecimal findTotalReturnedAmountByDateRange(LocalDate startDate, LocalDate endDate) {
        Integer clientId = AuthContext.getCurrentClientId();
        return salesReturnRepository.findTotalReturnedAmountByDateRange(startDate, endDate, clientId).orElse(BigDecimal.ZERO);
    }

    public List<SalesReturn> processReturns(List<ReturnRequestDTO> returnRequestDTOs) {
        List<SalesReturn> createdReturns = new ArrayList<>();
        for (ReturnRequestDTO dto : returnRequestDTOs) {
            SalesReturn newReturn = processReturn(dto);
            createdReturns.add(newReturn);
        }
        return createdReturns;
    }
}