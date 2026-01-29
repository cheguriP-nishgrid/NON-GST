package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.beans.property.SimpleObjectProperty;
import javafx.beans.property.SimpleStringProperty;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.image.Image;
import javafx.scene.layout.*;
import javafx.stage.FileChooser;
import javafx.stage.Window;
import org.nishgrid.clienterp.model.SalesSummaryReport;
import org.nishgrid.clienterp.service.ApiService;
import org.nishgrid.clienterp.util.AuthContext;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.Executors;
import java.util.stream.Collectors;

public class DashboardContentController {

    @FXML private VBox rootVBox;
    @FXML private ComboBox<String> financialYearCombo;
    @FXML private Label financialYearStatus;
    @FXML private TableView<SalesSummaryReport> todaySalesTable;
    @FXML private TableColumn<SalesSummaryReport, LocalDate> salesDateCol;
    @FXML private TableColumn<SalesSummaryReport, BigDecimal> salesTotalCol;
    @FXML private TableView<SalesSummaryReport> monthlyProfitTable;
    @FXML private TableColumn<SalesSummaryReport, LocalDate> monthlyFromCol;
    @FXML private TableColumn<SalesSummaryReport, LocalDate> monthlyToCol;
    @FXML private TableColumn<SalesSummaryReport, BigDecimal> monthlyProfitCol;
    @FXML private TableView<SalesSummaryReport> yearlyProfitTable;
    @FXML private TableColumn<SalesSummaryReport, String> yearlyYearCol;
    @FXML private TableColumn<SalesSummaryReport, BigDecimal> yearlyProfitCol;

    private int clientStartYear = 2023;
    private final String BASE_URL = ApiService.getBaseUrl()+ "/reports";
    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final ApiService apiService = new ApiService();

    @FXML
    public void initialize() {
        if (!AuthContext.isAuthenticated()) {
            showAuthenticationError();
            return;
        }
        populateFinancialYears();
        setupTableColumns();
        loadAllDashboardData();
    }

    private void showAuthenticationError() {
        Platform.runLater(() -> {
            Alert alert = new Alert(Alert.AlertType.ERROR, "Authentication required to load dashboard data. Please log in.");
            alert.showAndWait();
        });
    }

    private void loadAllDashboardData() {
        loadTodayReport();
        loadFinancialYearData();
    }

    private void populateFinancialYears() {
        int currentYear = LocalDate.now().getYear();
        int endYear = LocalDate.now().getMonthValue() < 4 ? currentYear - 1 : currentYear;

        financialYearCombo.getItems().clear();
        for (int year = clientStartYear; year <= endYear; year++) {
            String fy = String.format("%d-%02d", year, (year + 1) % 100);
            financialYearCombo.getItems().add(fy);
        }
        if (!financialYearCombo.getItems().isEmpty()) {
            financialYearCombo.getSelectionModel().selectLast();
            updateFinancialYearStatus();
        }
    }

    @FXML
    private void handleFinancialYearChange() {
        if (!AuthContext.isAuthenticated()) return;
        updateFinancialYearStatus();
        loadFinancialYearData();
    }

    private void updateFinancialYearStatus() {
        String selected = financialYearCombo.getValue();
        if (selected != null) {
            financialYearStatus.setText("Active Year: " + selected);
        }
    }

    private void setupTableColumns() {
        salesDateCol.setCellValueFactory(cell -> new SimpleObjectProperty<>(cell.getValue().getReportDate()));
        salesTotalCol.setCellValueFactory(cell -> new SimpleObjectProperty<>(cell.getValue().getTotalSales()));
        formatCurrencyColumn(salesTotalCol);

        monthlyFromCol.setCellValueFactory(cell -> new SimpleObjectProperty<>(cell.getValue().getReportDate()));
        monthlyToCol.setCellValueFactory(cell -> Optional.ofNullable(cell.getValue().getReportDate())
                .map(YearMonth::from)
                .map(YearMonth::atEndOfMonth)
                .map(SimpleObjectProperty::new)
                .orElseGet(SimpleObjectProperty::new));

        monthlyProfitCol.setCellValueFactory(cell -> new SimpleObjectProperty<>(cell.getValue().getTotalSales()));
        formatCurrencyColumn(monthlyProfitCol);

        yearlyYearCol.setCellValueFactory(cell -> Optional.ofNullable(cell.getValue().getReportDate())
                .map(LocalDate::getYear)
                .map(year -> String.format("%d-%02d", year, (year + 1) % 100))
                .map(SimpleStringProperty::new)
                .orElseGet(SimpleStringProperty::new));

        yearlyProfitCol.setCellValueFactory(cell -> new SimpleObjectProperty<>(cell.getValue().getTotalSales()));
        formatCurrencyColumn(yearlyProfitCol);
    }

    private <T> void formatCurrencyColumn(TableColumn<SalesSummaryReport, T> column) {
        column.setCellFactory(col -> new TableCell<>() {
            @Override
            protected void updateItem(T item, boolean empty) {
                super.updateItem(item, empty);
                if (item == null || empty) {
                    setText(null);
                } else if (item instanceof BigDecimal) {
                    setText(String.format("%,.2f", (BigDecimal) item));
                } else {
                    setText(item.toString());
                }
            }
        });
    }

    private void loadTodayReport() {
        generateReportListAsync("DAILY", LocalDate.now(), LocalDate.now())
                .thenAccept(reportList -> Platform.runLater(() -> {
                    todaySalesTable.setItems(FXCollections.observableArrayList(reportList));
                })).exceptionally(ex -> handleApiError("Today's Sales", ex));
    }

    private void loadFinancialYearData() {
        String selectedFY = financialYearCombo.getValue();
        if (selectedFY == null) return;
        int startYear = Integer.parseInt(selectedFY.substring(0, 4));

        loadMonthlyBreakdown(startYear);
        loadYearlySummary(startYear);
    }

    private void loadMonthlyBreakdown(int startYear) {
        LocalDate fyStartDate = LocalDate.of(startYear, 4, 1);
        LocalDate fyEndDate = fyStartDate.plusYears(1).minusDays(1);

        generateReportListAsync("MONTHLY_BREAKDOWN", fyStartDate, fyEndDate)
                .thenAccept(monthlyReports -> Platform.runLater(() -> {
                    monthlyProfitTable.setItems(FXCollections.observableArrayList(monthlyReports));
                })).exceptionally(ex -> handleApiError("Monthly Breakdown", ex));
    }

    private void loadYearlySummary(int startYear) {
        LocalDate fyStartDate = LocalDate.of(startYear, 4, 1);
        LocalDate fyEndDate = fyStartDate.plusYears(1).minusDays(1);

        generateReportListAsync("FINANCIAL_YEAR", fyStartDate, fyEndDate)
                .thenAccept(yearlyReports -> Platform.runLater(() -> {
                    yearlyProfitTable.setItems(FXCollections.observableArrayList(yearlyReports));
                })).exceptionally(ex -> handleApiError("Yearly Summary", ex));
    }

    // Single source of truth for making authenticated API calls and deserializing a list
    private CompletableFuture<List<SalesSummaryReport>> generateReportListAsync(String reportType, LocalDate startDate, LocalDate endDate) {
        return CompletableFuture.supplyAsync(() -> {
            try {
                if (!AuthContext.isAuthenticated()) return new ArrayList<>();

                Map<String, Object> payload = new HashMap<>();
                payload.put("reportType", reportType);
                payload.put("startDate", startDate.toString());
                payload.put("endDate", endDate.toString());
                String jsonPayload = objectMapper.writeValueAsString(payload);

                // CRITICAL FIX: Inject Authorization Header and perform request
                HttpRequest request = apiService.addAuthHeader(HttpRequest.newBuilder())
                        .uri(URI.create(BASE_URL + "/generate"))
                        .header("Content-Type", "application/json")
                        .POST(HttpRequest.BodyPublishers.ofString(jsonPayload))
                        .build();

                HttpResponse<String> response = httpClient.send(request, HttpResponse.BodyHandlers.ofString());

                if (response.statusCode() == 200 && !response.body().isEmpty()) {
                    String body = response.body();

                    // FIX: Handle both single object and list responses gracefully
                    if (body.startsWith("[")) {
                        // Backend returns a List: Deserialize directly
                        return objectMapper.readValue(body, new TypeReference<List<SalesSummaryReport>>() {});
                    } else if (body.startsWith("{")) {
                        // Backend returns a single Object (expected for DAILY/FINANCIAL_YEAR): Wrap it in a list
                        SalesSummaryReport singleReport = objectMapper.readValue(body, SalesSummaryReport.class);
                        return List.of(singleReport);
                    }
                } else if (response.statusCode() == 401 || response.statusCode() == 403) {
                    Platform.runLater(this::showAuthenticationError);
                    return new ArrayList<>();
                }
                // Log and return empty list on other non-200 status or empty body
                return new ArrayList<>();
            } catch (IOException e) {
                // Catch MismatchedInputException and all IO/Jackson errors
                e.printStackTrace();
                // Return empty list to prevent NullPointerException in UI thread
                return new ArrayList<>();
            } catch (Exception e) {
                // Catch other exceptions (e.g., network timeout)
                e.printStackTrace();
                return new ArrayList<>();
            }
        }, Executors.newCachedThreadPool());
    }

    // Kept for compatibility with previous calls, now delegates to List fetch
    private CompletableFuture<List<SalesSummaryReport>> generateReportAsync(String reportType, LocalDate startDate, LocalDate endDate) {
        return generateReportListAsync(reportType, startDate, endDate);
    }

    private Void handleApiError(String context, Throwable ex) {
        String message = Optional.ofNullable(ex.getCause()).orElse(ex).getMessage();
        Platform.runLater(() -> new Alert(Alert.AlertType.ERROR, "Error loading " + context + ": " + message).show());
        return null;
    }

    @FXML
    private void handleChangePhoto() {
        FileChooser fileChooser = new FileChooser();
        fileChooser.setTitle("Select Background Image");
        fileChooser.getExtensionFilters().add(new FileChooser.ExtensionFilter("Image Files", "*.png", "*.jpg", "*.jpeg"));
        Window stage = rootVBox.getScene().getWindow();
        File selectedFile = fileChooser.showOpenDialog(stage);
        if (selectedFile != null) {
            Image image = new Image(selectedFile.toURI().toString());
            BackgroundImage bg = new BackgroundImage(image, BackgroundRepeat.NO_REPEAT, BackgroundRepeat.NO_REPEAT, BackgroundPosition.CENTER, new BackgroundSize(1.0, 1.0, true, true, false, false));
            rootVBox.setBackground(new Background(bg));
        }
    }
}