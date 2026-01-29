package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.dto.DailySummaryDTO;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.data.domain.Sort;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public interface SalesInvoiceRepository extends JpaRepository<SalesInvoice, Long>, JpaSpecificationExecutor<SalesInvoice> {

    @Query("SELECT si FROM SalesInvoice si JOIN FETCH si.customer c " +
            "WHERE si.clientId = :clientId AND (lower(si.invoiceNo) LIKE lower(concat('%', :keyword, '%')) OR " +
            "lower(c.name) LIKE lower(concat('%', :keyword, '%'))) " +
            "ORDER BY si.invoiceId DESC")
    List<SalesInvoice> searchInvoices(@Param("keyword") String keyword, @Param("clientId") Integer clientId);

    @Query("SELECT new org.nishgrid.clienterp.dto.DailySummaryDTO(" +
            "COALESCE(SUM(s.paidAmount), 0), " +
            "COALESCE(SUM(s.gstAmount), 0), " +
            "COALESCE(SUM(s.discount), 0), " +
            "(SELECT COUNT(si.id) FROM SalesItem si WHERE si.invoice.invoiceDate = :date AND si.invoice.status = 'PAID' AND si.invoice.clientId = :clientId), " +
            "COALESCE(COUNT(DISTINCT s.customer.id), 0L)) " +
            "FROM SalesInvoice s WHERE s.invoiceDate = :date AND s.status = 'PAID' AND s.clientId = :clientId")
    DailySummaryDTO getDailySummary(@Param("date") LocalDate date, @Param("clientId") Integer clientId);

    @Query("SELECT new org.nishgrid.clienterp.dto.DailySummaryDTO(" +
            "COALESCE(SUM(s.paidAmount), 0), " +
            "COALESCE(SUM(s.gstAmount), 0), " +
            "COALESCE(SUM(s.discount), 0), " +
            "(SELECT COUNT(si.id) FROM SalesItem si WHERE YEAR(si.invoice.invoiceDate) = :year AND MONTH(si.invoice.invoiceDate) = :month AND si.invoice.status = 'PAID' AND si.invoice.clientId = :clientId), " +
            "COALESCE(COUNT(DISTINCT s.customer.id), 0L)) " +
            "FROM SalesInvoice s WHERE YEAR(s.invoiceDate) = :year AND MONTH(s.invoiceDate) = :month AND s.status = 'PAID' AND s.clientId = :clientId")
    DailySummaryDTO getMonthlySummary(@Param("year") int year, @Param("month") int month, @Param("clientId") Integer clientId);

    @Query("SELECT new org.nishgrid.clienterp.dto.DailySummaryDTO(" +
            "COALESCE(SUM(s.paidAmount), 0), " +
            "COALESCE(SUM(s.gstAmount), 0), " +
            "COALESCE(SUM(s.discount), 0), " +
            "(SELECT COUNT(si.id) FROM SalesItem si WHERE YEAR(si.invoice.invoiceDate) = :year AND si.invoice.status = 'PAID' AND si.invoice.clientId = :clientId), " +
            "COALESCE(COUNT(DISTINCT s.customer.id), 0L)) " +
            "FROM SalesInvoice s WHERE YEAR(s.invoiceDate) = :year AND s.status = 'PAID' AND s.clientId = :clientId")
    DailySummaryDTO getYearlySummary(@Param("year") int year, @Param("clientId") Integer clientId);

    @Query("SELECT new org.nishgrid.clienterp.dto.DailySummaryDTO(" +
            "COALESCE(SUM(s.paidAmount), 0), " +
            "COALESCE(SUM(s.gstAmount), 0), " +
            "COALESCE(SUM(s.discount), 0), " +
            "(SELECT COUNT(si.id) FROM SalesItem si WHERE si.invoice.invoiceDate BETWEEN :startDate AND :endDate AND si.invoice.status = 'PAID' AND si.invoice.clientId = :clientId), " +
            "COALESCE(COUNT(DISTINCT s.customer.id), 0L)) " +
            "FROM SalesInvoice s WHERE s.invoiceDate BETWEEN :startDate AND :endDate AND s.status = 'PAID' AND s.clientId = :clientId")
    DailySummaryDTO getRangeSummary(@Param("startDate") LocalDate startDate, @Param("endDate") LocalDate endDate, @Param("clientId") Integer clientId);

    @Query("SELECT si FROM SalesInvoice si LEFT JOIN FETCH si.salesItems WHERE si.invoiceId = :invoiceId AND si.clientId = :clientId")
    Optional<SalesInvoice> findByIdWithItems(@Param("invoiceId") Long invoiceId, @Param("clientId") Integer clientId);

    @Query("SELECT s.invoiceNo FROM SalesInvoice s WHERE s.clientId = :clientId ORDER BY s.invoiceId DESC")
    List<String> findInvoiceNumbers(@Param("clientId") Integer clientId, Pageable pageable);

    Optional<SalesInvoice> findByInvoiceIdAndClientId(Long invoiceId, Integer clientId);

    List<SalesInvoice> findByStatusIgnoreCaseAndClientId(String status, Integer clientId);

    List<SalesInvoice> findAllByClientId(Integer clientId, Sort sort);

    @Query("SELECT si FROM SalesInvoice si JOIN FETCH si.customer c " +
            "WHERE si.clientId = :clientId AND si.invoiceDate BETWEEN :startDate AND :endDate AND si.status = :status " +
            "ORDER BY si.invoiceDate DESC")
    List<SalesInvoice> findByInvoiceDateBetweenAndStatusWithCustomer(
            @Param("startDate") LocalDate startDate,
            @Param("endDate") LocalDate endDate,
            @Param("status") String status,
            @Param("clientId") Integer clientId
    );

    @Query("SELECT si FROM SalesInvoice si JOIN FETCH si.customer c " +
            "WHERE si.clientId = :clientId AND si.invoiceDate BETWEEN :startDate AND :endDate AND si.status IN :statuses " +
            "ORDER BY si.invoiceDate DESC")
    List<SalesInvoice> findByInvoiceDateBetweenAndStatusIn(
            @Param("startDate") LocalDate startDate,
            @Param("endDate") LocalDate endDate,
            @Param("statuses") List<String> statuses,
            @Param("clientId") Integer clientId
    );

    @Query("SELECT si FROM SalesInvoice si JOIN FETCH si.customer WHERE si.invoiceId = :invoiceId AND si.clientId = :clientId")
    Optional<SalesInvoice> findByIdWithCustomer(@Param("invoiceId") Long invoiceId, @Param("clientId") Integer clientId);

    @Query("SELECT si FROM SalesInvoice si JOIN FETCH si.customer c LEFT JOIN FETCH si.salesItems s WHERE si.invoiceId = :invoiceId AND si.clientId = :clientId")
    Optional<SalesInvoice> findByIdWithDetails(@Param("invoiceId") Long invoiceId, @Param("clientId") Integer clientId);

    @Query("SELECT si FROM SalesInvoice si JOIN FETCH si.customer c WHERE si.clientId = :clientId ORDER BY si.invoiceId DESC")
    List<SalesInvoice> findAllWithCustomer(@Param("clientId") Integer clientId);

    List<SalesInvoice> findByStatusInIgnoreCaseAndClientId(List<String> statuses, Integer clientId);

    List<SalesInvoice> findByInvoiceDateBetweenAndStatusInAndClientId(LocalDate startDate, LocalDate endDate, List<String> statuses, Integer clientId);
}