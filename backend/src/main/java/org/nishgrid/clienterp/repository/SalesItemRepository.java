package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.dto.HsnAggregationDTO;
import org.nishgrid.clienterp.model.SalesItem;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface SalesItemRepository extends JpaRepository<SalesItem, Long> {
    @Query("SELECT new org.nishgrid.clienterp.dto.HsnAggregationDTO(" +
            "s.hsnCode, SUM(s.netWeight), SUM(s.totalPrice - s.taxAmount), SUM(s.taxAmount)) " +
            "FROM SalesItem s WHERE YEAR(s.invoice.invoiceDate) = :year AND MONTH(s.invoice.invoiceDate) = :month " +
            "GROUP BY s.hsnCode")
    List<HsnAggregationDTO> getHsnSummaryForMonth(@Param("year") int year, @Param("month") int month);
}
