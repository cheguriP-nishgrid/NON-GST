package org.nishgrid.clienterp.service;

import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.nishgrid.clienterp.dto.DailySummaryDTO;
import org.nishgrid.clienterp.dto.ReportGenerationRequest;
import org.nishgrid.clienterp.model.SalesSummaryReport;
import org.nishgrid.clienterp.model.SalesSummaryReport.ReportType;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.nishgrid.clienterp.repository.SalesSummaryReportRepository;
import org.nishgrid.clienterp.security.AuthContext;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.YearMonth;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

@Service
public class SalesReportService {

    @Autowired private SalesInvoiceRepository invoiceRepository;
    @Autowired private SalesSummaryReportRepository reportRepository;

    @Transactional
    public List<SalesSummaryReport> generateReport(ReportGenerationRequest request) {
        SalesSummaryReport singleReport;

        switch (request.getReportType()) {
            case DAILY:
                singleReport = generateAndSaveDailyReport(request.getStartDate());
                return List.of(singleReport);
            case MONTHLY:
                singleReport = generateAndSaveMonthlyReport(YearMonth.from(request.getStartDate()));
                return List.of(singleReport);
            case YEARLY:
                singleReport = generateAndSaveYearlyReport(request.getStartDate().getYear());
                return List.of(singleReport);
            case FINANCIAL_YEAR:
                singleReport = generateAndSaveFinancialYearReport(request.getStartDate().getYear());
                return List.of(singleReport);
            case CUSTOM:
                if (request.getEndDate() == null) {
                    throw new IllegalArgumentException("End date is required for custom range reports.");
                }
                if (request.getStartDate().isAfter(request.getEndDate())) {
                    throw new IllegalArgumentException("Start date cannot be after end date.");
                }
                singleReport = generateAndSaveCustomRangeReport(request.getStartDate(), request.getEndDate(), ReportType.CUSTOM);
                return List.of(singleReport);
            case MONTHLY_BREAKDOWN:
                if (request.getEndDate() == null) {
                    throw new IllegalArgumentException("End date is required for MONTHLY_BREAKDOWN range.");
                }
                return generateAndSaveMonthlyBreakdown(request.getStartDate(), request.getEndDate());
            default:
                throw new IllegalArgumentException("Unsupported report type: " + request.getReportType());
        }
    }

    @Transactional
    public List<SalesSummaryReport> generateAndSaveMonthlyBreakdown(LocalDate startDate, LocalDate endDate) {
        List<SalesSummaryReport> reports = new ArrayList<>();
        // Start month is always April (4) for a financial year start or the given start month
        LocalDate currentMonth = startDate;

        // Iterate through all months in the range
        while (currentMonth.isBefore(endDate) || currentMonth.isEqual(endDate)) {
            // Generate the report for the current month
            SalesSummaryReport report = generateAndSaveMonthlyReport(YearMonth.from(currentMonth));
            reports.add(report);

            // Move to the next month
            currentMonth = currentMonth.plusMonths(1);

            // If the next month is after the actual end date, stop.
            if (currentMonth.getMonthValue() == (endDate.plusMonths(1)).getMonthValue() && currentMonth.getYear() == (endDate.plusMonths(1)).getYear()) {
                break;
            }
        }
        return reports;
    }

    private SalesSummaryReport generateAndSaveDailyReport(LocalDate date) {
        Integer clientId = AuthContext.getCurrentClientId();
        DailySummaryDTO summary = invoiceRepository.getDailySummary(date, clientId);
        SalesSummaryReport report = new SalesSummaryReport();
        report.setClientId(clientId);
        report.setReportDate(date);
        report.setReportType(ReportType.DAILY);
        populateReportFromSummary(report, summary);
        return reportRepository.save(report);
    }

    private SalesSummaryReport generateAndSaveMonthlyReport(YearMonth yearMonth) {
        Integer clientId = AuthContext.getCurrentClientId();
        DailySummaryDTO summary = invoiceRepository.getMonthlySummary(yearMonth.getYear(), yearMonth.getMonthValue(), clientId);
        SalesSummaryReport report = new SalesSummaryReport();
        report.setClientId(clientId);
        report.setReportDate(yearMonth.atDay(1));
        report.setReportType(ReportType.MONTHLY);
        populateReportFromSummary(report, summary);
        return reportRepository.save(report);
    }

    private SalesSummaryReport generateAndSaveYearlyReport(int year) {
        Integer clientId = AuthContext.getCurrentClientId();
        DailySummaryDTO summary = invoiceRepository.getYearlySummary(year, clientId);
        SalesSummaryReport report = new SalesSummaryReport();
        report.setClientId(clientId);
        report.setReportDate(LocalDate.of(year, 1, 1));
        report.setReportType(ReportType.YEARLY);
        populateReportFromSummary(report, summary);
        return reportRepository.save(report);
    }

    private SalesSummaryReport generateAndSaveFinancialYearReport(int startYear) {
        Integer clientId = AuthContext.getCurrentClientId();
        LocalDate start = LocalDate.of(startYear, 4, 1);
        LocalDate end = LocalDate.of(startYear + 1, 3, 31);
        DailySummaryDTO summary = invoiceRepository.getRangeSummary(start, end, clientId);
        SalesSummaryReport report = new SalesSummaryReport();
        report.setClientId(clientId);
        report.setReportDate(start);
        report.setReportType(ReportType.FINANCIAL_YEAR);
        populateReportFromSummary(report, summary);
        return reportRepository.save(report);
    }

    private SalesSummaryReport generateAndSaveCustomRangeReport(LocalDate startDate, LocalDate endDate, ReportType type) {
        Integer clientId = AuthContext.getCurrentClientId();
        DailySummaryDTO summary = invoiceRepository.getRangeSummary(startDate, endDate, clientId);
        SalesSummaryReport report = new SalesSummaryReport();
        report.setClientId(clientId);
        report.setReportDate(startDate);
        report.setReportType(type);
        populateReportFromSummary(report, summary);
        return reportRepository.save(report);
    }

    private SalesSummaryReport generateAndSaveCustomRangeReport(LocalDate startDate, LocalDate endDate) {
        return generateAndSaveCustomRangeReport(startDate, endDate, ReportType.CUSTOM);
    }

    private void populateReportFromSummary(SalesSummaryReport report, DailySummaryDTO summary) {
        report.setTotalSales(summary.getTotalSales());
        report.setTotalTax(summary.getTotalTax());
        report.setTotalDiscount(summary.getTotalDiscount());
        report.setTotalItemsSold(Math.toIntExact(summary.getTotalItemsSold()));
        report.setTotalCustomers(Math.toIntExact(summary.getTotalCustomers()));
        report.setGeneratedOn(LocalDateTime.now());
    }

    @Scheduled(cron = "0 5 0 * * *")
    public void generateScheduledDailyReport() {
    }

    public List<SalesSummaryReport> getReports(String type) {
        Integer clientId = AuthContext.getCurrentClientId();
        if (type == null || type.isEmpty() || type.equalsIgnoreCase("ALL")) {
            return reportRepository.findAllByClientId(clientId);
        }
        try {
            return reportRepository.findByReportTypeAndClientIdOrderByReportDateDesc(ReportType.valueOf(type.toUpperCase()), clientId);
        } catch (IllegalArgumentException e) {
            return List.of();
        }
    }

    public byte[] downloadReportAsExcel(Long reportId) throws IOException {
        Integer clientId = AuthContext.getCurrentClientId();
        SalesSummaryReport report = reportRepository.findByReportIdAndClientId(reportId, clientId)
                .orElseThrow(() -> new IOException("Report with ID " + reportId + " not found or access denied."));

        try (Workbook workbook = new XSSFWorkbook()) {
            Sheet sheet = workbook.createSheet("Sales Summary");

            CellStyle headerStyle = workbook.createCellStyle();
            Font font = workbook.createFont();
            font.setBold(true);
            headerStyle.setFont(font);

            String[] headers = {"Metric", "Value"};
            Row header = sheet.createRow(0);
            for (int i = 0; i < headers.length; i++) {
                Cell cell = header.createCell(i);
                cell.setCellValue(headers[i]);
                cell.setCellStyle(headerStyle);
            }

            createRow(sheet, 1, "Report ID", report.getReportId());
            createRow(sheet, 2, "Report Date", report.getReportDate().toString());
            createRow(sheet, 3, "Report Type", report.getReportType().toString());
            createRow(sheet, 4, "Total Sales (₹)", report.getTotalSales());

            createRow(sheet, 5, "Total Discount (₹)", report.getTotalDiscount());
            createRow(sheet, 6, "Items Sold", report.getTotalItemsSold());
            createRow(sheet, 7, "Total Customers", report.getTotalCustomers());
            createRow(sheet, 8, "Generated On", report.getGeneratedOn().toString());

            sheet.autoSizeColumn(0);
            sheet.autoSizeColumn(1);

            try (ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
                workbook.write(baos);
                return baos.toByteArray();
            }
        }
    }

    private void createRow(Sheet sheet, int rowNum, String label, Object value) {
        Row row = sheet.createRow(rowNum);
        row.createCell(0).setCellValue(label);

        if (value instanceof Number) {
            row.createCell(1).setCellValue(((Number) value).doubleValue());
        } else if (value != null) {
            row.createCell(1).setCellValue(value.toString());
        } else {
            row.createCell(1).setCellValue("N/A");
        }
    }
}