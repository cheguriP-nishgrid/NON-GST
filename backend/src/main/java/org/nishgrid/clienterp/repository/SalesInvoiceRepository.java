package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.dto.DailySummaryDTO;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public interface SalesInvoiceRepository extends JpaRepository<SalesInvoice, Long> {

    @Query("SELECT si FROM SalesInvoice si JOIN si.customer c " +
            "WHERE lower(si.invoiceNo) LIKE lower(concat('%', :keyword, '%')) OR " +
            "lower(c.name) LIKE lower(concat('%', :keyword, '%'))")
    List<SalesInvoice> searchByInvoiceNoOrCustomerName(@Param("keyword") String keyword);


    @Query("SELECT new org.nishgrid.clienterp.dto.DailySummaryDTO(" +
            "COALESCE(SUM(s.totalAmount), 0.0), " +
            "COALESCE(SUM(s.gstAmount), 0.0), " +
            "COALESCE(SUM(s.discount), 0.0), " +
            "(SELECT COUNT(si.id) FROM SalesItem si WHERE si.invoice.invoiceDate = :date), " + // Subquery for accurate item count
            "COALESCE(COUNT(DISTINCT s.customer.customerId), 0L)) " +
            "FROM SalesInvoice s WHERE s.invoiceDate = :date")
    DailySummaryDTO getDailySummary(@Param("date") LocalDate date);
    @Query("SELECT new org.nishgrid.clienterp.dto.DailySummaryDTO(" +
            "COALESCE(SUM(s.totalAmount), 0.0), " +
            "COALESCE(SUM(s.gstAmount), 0.0), " +
            "COALESCE(SUM(s.discount), 0.0), " +
            "(SELECT COUNT(si.id) FROM SalesItem si WHERE YEAR(si.invoice.invoiceDate) = :year AND MONTH(si.invoice.invoiceDate) = :month), " +
            "COALESCE(COUNT(DISTINCT s.customer.customerId), 0L)) " +
            "FROM SalesInvoice s WHERE YEAR(s.invoiceDate) = :year AND MONTH(s.invoiceDate) = :month")
    DailySummaryDTO getMonthlySummary(@Param("year") int year, @Param("month") int month);




    @Query("SELECT si FROM SalesInvoice si LEFT JOIN FETCH si.salesItems WHERE si.invoiceId = :invoiceId")
    Optional<SalesInvoice> findByIdWithItems(@Param("invoiceId") Long invoiceId);
}
