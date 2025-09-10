package org.nishgrid.clienterp.controller;

import org.nishgrid.clienterp.dto.OtherExpenseResponse;
import org.nishgrid.clienterp.dto.ReportRequest;
import org.nishgrid.clienterp.model.SalesSummaryReport;
import org.nishgrid.clienterp.service.OtherExpenseService;
import org.nishgrid.clienterp.service.SalesReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.List;

@RestController
@RequestMapping("/api/reports")
public class ReportController {

    @Autowired
    private SalesReportService reportService;
    private OtherExpenseService expenseService;

    @PostMapping("/generate/daily")
    public SalesSummaryReport generateDailyReportForDate(
            @RequestParam("date") @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return reportService.generateAndSaveDailyReport(date);
    }

    @GetMapping
    public List<SalesSummaryReport> getReports(@RequestParam(value = "type", required = false) String type) {
        return reportService.getReports(type);
    }

    @GetMapping("/{id}/download")
    public ResponseEntity<byte[]> downloadReport(@PathVariable("id") Long id) throws IOException {
        byte[] excelData = reportService.downloadReportAsExcel(id);
        String filename = "sales_report_" + id + ".xlsx";

        return ResponseEntity.ok()
                .header(HttpHeaders.CONTENT_DISPOSITION, "attachment; filename=\"" + filename + "\"")
                .contentType(MediaType.APPLICATION_OCTET_STREAM)
                .body(excelData);
    }
    @PostMapping("/generate/monthly")
    public SalesSummaryReport generateMonthlyReportForDate(@RequestParam("yearMonth") String yearMonth) {

        YearMonth ym = YearMonth.parse(yearMonth);
        return reportService.generateAndSaveMonthlyReport(ym);
    }
    @Autowired
    public ReportController(OtherExpenseService expenseService) {
        this.expenseService = expenseService;
    }

    @PostMapping("/other-expenses")
    public List<OtherExpenseResponse> generateOtherExpenseReport(@RequestBody ReportRequest request) {
        return expenseService.generateExpenseReport(request);
    }
}