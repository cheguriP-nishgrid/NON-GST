package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.stage.FileChooser;
import org.nishgrid.clienterp.dto.SalesReportDTO;
import org.nishgrid.clienterp.model.SalesReport;

import java.io.File;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.file.Files;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.stream.Collectors;

public class SalesreportController {

    @FXML private ComboBox<String> reportTypeFilter;
    @FXML private ComboBox<String> generateTypeBox;
    @FXML private DatePicker generateDatePicker;
    @FXML private TableView<SalesReport> reportTable;
    @FXML private TableColumn<SalesReport, Integer> idCol;
    @FXML private TableColumn<SalesReport, String> dateCol, typeCol, generatedOnCol;
    @FXML private TableColumn<SalesReport, Number> salesCol, taxCol, discountCol;
    @FXML private TableColumn<SalesReport, Integer> itemsCol, customersCol;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final String API_BASE_URL = "http://localhost:8080/api/reports";
    private final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
    private final DateTimeFormatter yearMonthFormatter = DateTimeFormatter.ofPattern("yyyy-MM");

    @FXML
    public void initialize() {
        reportTypeFilter.setItems(FXCollections.observableArrayList("ALL", "DAILY", "MONTHLY", "YEARLY"));
        reportTypeFilter.setValue("ALL");
        generateTypeBox.setItems(FXCollections.observableArrayList("DAILY", "MONTHLY")); // YEARLY can be added later
        generateTypeBox.setValue("DAILY");
        generateDatePicker.setValue(LocalDate.now());

        idCol.setCellValueFactory(data -> data.getValue().reportIdProperty().asObject());
        dateCol.setCellValueFactory(data -> data.getValue().reportDateProperty());
        typeCol.setCellValueFactory(data -> data.getValue().reportTypeProperty());
        salesCol.setCellValueFactory(data -> data.getValue().totalSalesProperty());
        taxCol.setCellValueFactory(data -> data.getValue().totalTaxProperty());
        discountCol.setCellValueFactory(data -> data.getValue().totalDiscountProperty());
        itemsCol.setCellValueFactory(data -> data.getValue().totalItemsSoldProperty().asObject());
        customersCol.setCellValueFactory(data -> data.getValue().totalCustomersProperty().asObject());
        generatedOnCol.setCellValueFactory(data -> data.getValue().generatedOnProperty());

        reportTypeFilter.setOnAction(e -> loadReports());
        loadReports();
    }

    private void loadReports() {
        String type = reportTypeFilter.getValue();
        String url = API_BASE_URL;
        if (type != null && !type.equals("ALL")) {
            url += "?type=" + type;
        }

        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(url)).GET().build();
        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenApply(HttpResponse::body)
                .thenAccept(body -> {
                    try {
                        List<SalesReportDTO> dtoList = objectMapper.readValue(body, new TypeReference<>() {});
                        List<SalesReport> fxList = dtoList.stream().map(this::dtoToFx).collect(Collectors.toList());
                        Platform.runLater(() -> reportTable.setItems(FXCollections.observableArrayList(fxList)));
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                });
    }

    @FXML
    private void handleGenerateReport() {
        String reportType = generateTypeBox.getValue();
        LocalDate selectedDate = generateDatePicker.getValue();

        if (selectedDate == null || reportType == null) {
            showAlert("Please select a report type and a date.");
            return;
        }

        String url;
        switch (reportType.toUpperCase()) {
            case "DAILY":
                url = API_BASE_URL + "/generate/daily?date=" + selectedDate.toString();
                break;
            case "MONTHLY":
                String yearMonth = selectedDate.format(yearMonthFormatter);
                url = API_BASE_URL + "/generate/monthly?yearMonth=" + yearMonth;
                break;
            // Add a case for YEARLY when the backend is ready
            default:
                showAlert("Selected report type is not supported for generation yet.");
                return;
        }

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(url))
                .POST(HttpRequest.BodyPublishers.noBody())
                .build();

        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenAccept(response -> {
                    if (response.statusCode() == 200) {
                        Platform.runLater(() -> {
                            showAlert("Report for " + selectedDate + " generated successfully!");
                            loadReports();
                        });
                    } else {
                        Platform.runLater(() -> showAlert("Failed to generate report. Response: " + response.body()));
                    }
                });
    }

    @FXML
    private void handleDownload() {
        SalesReport selected = reportTable.getSelectionModel().getSelectedItem();
        if (selected == null) {
            showAlert("Please select a report to download.");
            return;
        }

        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(API_BASE_URL + "/" + selected.getReportId() + "/download"))
                .GET().build();

        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofByteArray())
                .thenAccept(response -> {
                    if (response.statusCode() == 200) {
                        Platform.runLater(() -> saveExcelFile(response.body(), selected.getReportId()));
                    } else {
                        Platform.runLater(() -> showAlert("Failed to download report."));
                    }
                });
    }

    private void saveExcelFile(byte[] excelData, int reportId) {
        FileChooser fileChooser = new FileChooser();
        fileChooser.setTitle("Save Report");
        fileChooser.setInitialFileName("sales_report_" + reportId + ".xlsx");
        FileChooser.ExtensionFilter extFilter = new FileChooser.ExtensionFilter("Excel files (*.xlsx)", "*.xlsx");
        fileChooser.getExtensionFilters().add(extFilter);
        File file = fileChooser.showSaveDialog(reportTable.getScene().getWindow());

        if (file != null) {
            try {
                Files.write(file.toPath(), excelData);
                showAlert("Report saved successfully!");
            } catch (Exception e) {
                showAlert("Error saving file.");
                e.printStackTrace();
            }
        }
    }

    private SalesReport dtoToFx(SalesReportDTO dto) {
        return new SalesReport(
                dto.getReportId().intValue(),
                dto.getReportDate().toString(),
                dto.getReportType(),
                dto.getTotalSales(),
                dto.getTotalTax(),
                dto.getTotalDiscount(),
                dto.getTotalItemsSold(),
                dto.getTotalCustomers(),
                dto.getGeneratedOn().format(formatter)
        );
    }

    private void showAlert(String msg) {
        new Alert(Alert.AlertType.INFORMATION, msg).showAndWait();
    }
}