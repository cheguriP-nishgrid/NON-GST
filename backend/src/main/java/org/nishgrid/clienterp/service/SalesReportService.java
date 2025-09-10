package org.nishgrid.clienterp.service;

import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.nishgrid.clienterp.dto.DailySummaryDTO;
import org.nishgrid.clienterp.model.SalesSummaryReport;
import org.nishgrid.clienterp.model.SalesSummaryReport.ReportType;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.nishgrid.clienterp.repository.SalesSummaryReportRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.YearMonth;
import java.util.List;

@Service
public class SalesReportService {

    @Autowired private SalesInvoiceRepository invoiceRepository;
    @Autowired private SalesSummaryReportRepository reportRepository;


    public SalesSummaryReport generateAndSaveDailyReport(LocalDate date) {
        DailySummaryDTO summary = invoiceRepository.getDailySummary(date);

        SalesSummaryReport report = new SalesSummaryReport();
        report.setReportDate(date);
        report.setReportType(ReportType.DAILY);
        report.setTotalSales(summary.getTotalSales());
        report.setTotalTax(summary.getTotalTax());
        report.setTotalDiscount(summary.getTotalDiscount());
        report.setTotalItemsSold(summary.getTotalItemsSold().intValue());
        report.setTotalCustomers(summary.getTotalCustomers().intValue());
        report.setGeneratedOn(LocalDateTime.now());

        return reportRepository.save(report);
    }


    @Scheduled(cron = "0 5 0 * * *")
    public void generateScheduledDailyReport() {
        LocalDate yesterday = LocalDate.now().minusDays(1);
        generateAndSaveDailyReport(yesterday);
        System.out.println("Generated daily sales report for: " + yesterday);
    }

    public List<SalesSummaryReport> getReports(String type) {
        if (type == null || type.isEmpty() || type.equalsIgnoreCase("ALL")) {
            return reportRepository.findAll();
        }
        return reportRepository.findByReportTypeOrderByReportDateDesc(ReportType.valueOf(type.toUpperCase()));
    }

    public byte[] downloadReportAsExcel(Long reportId) throws IOException {
        SalesSummaryReport report = reportRepository.findById(reportId).orElseThrow();

        try (Workbook workbook = new XSSFWorkbook()) {
            Sheet sheet = workbook.createSheet("Sales Summary");

            Row header = sheet.createRow(0);
            header.createCell(0).setCellValue("Metric");
            header.createCell(1).setCellValue("Value");

            createRow(sheet, 1, "Report ID", report.getReportId());
            createRow(sheet, 2, "Report Date", report.getReportDate().toString());
            createRow(sheet, 3, "Report Type", report.getReportType().toString());
            createRow(sheet, 4, "Total Sales", report.getTotalSales());
            createRow(sheet, 5, "Total Tax", report.getTotalTax());
            createRow(sheet, 6, "Total Discount", report.getTotalDiscount());
            createRow(sheet, 7, "Items Sold", report.getTotalItemsSold());
            createRow(sheet, 8, "Customers", report.getTotalCustomers());
            createRow(sheet, 9, "Generated On", report.getGeneratedOn().toString());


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
        } else {
            row.createCell(1).setCellValue(String.valueOf(value));
        }
    }
    public SalesSummaryReport generateAndSaveMonthlyReport(YearMonth yearMonth) {
        DailySummaryDTO summary = invoiceRepository.getMonthlySummary(yearMonth.getYear(), yearMonth.getMonthValue());

        SalesSummaryReport report = new SalesSummaryReport();
        report.setReportDate(yearMonth.atDay(1));
        report.setReportType(ReportType.MONTHLY);
        report.setTotalSales(summary.getTotalSales());
        report.setTotalTax(summary.getTotalTax());
        report.setTotalDiscount(summary.getTotalDiscount());
        report.setTotalItemsSold(summary.getTotalItemsSold().intValue());
        report.setTotalCustomers(summary.getTotalCustomers().intValue());
        report.setGeneratedOn(LocalDateTime.now());

        return reportRepository.save(report);
    }
}