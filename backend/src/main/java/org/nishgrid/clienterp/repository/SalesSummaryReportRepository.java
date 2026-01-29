package org.nishgrid.clienterp.repository;

import org.nishgrid.clienterp.model.SalesSummaryReport;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface SalesSummaryReportRepository extends JpaRepository<SalesSummaryReport, Long> {

    // 1. ORIGINAL METHOD updated to include clientId
    /**
     * Finds all reports of a specific type (DAILY, MONTHLY, or YEARLY) for a given client
     * and orders them by the report date, with the most recent appearing first.
     */
    List<SalesSummaryReport> findByReportTypeAndClientIdOrderByReportDateDesc(
            SalesSummaryReport.ReportType reportType,
            Integer clientId);

    // 2. NEW METHOD to support findAll() in the service
    List<SalesSummaryReport> findAllByClientId(Integer clientId);

    // 3. FIXED: Changed 'findByIdAndClientId' to 'findByReportIdAndClientId'
    Optional<SalesSummaryReport> findByReportIdAndClientId(Long reportId, Integer clientId);
}