package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.beans.property.SimpleObjectProperty;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.geometry.Pos;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.scene.control.*;
import javafx.scene.layout.HBox;
import javafx.stage.FileChooser;
import javafx.stage.Modality;
import javafx.stage.Stage;
import org.nishgrid.clienterp.dto.SalesListResponse;
import org.nishgrid.clienterp.dto.SalesRecordDto;
import org.nishgrid.clienterp.dto.SalesReturnTotalAmountDto;
import org.nishgrid.clienterp.model.SalesRecordFX;
import org.nishgrid.clienterp.service.ApiService;
import org.nishgrid.clienterp.util.AuthContext;
import org.nishgrid.clienterp.util.DateUtils;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.file.Files;
import java.text.NumberFormat;
import java.time.LocalDate;
import java.util.List;
import java.util.Locale;
import java.util.Optional;
import java.util.stream.Collectors;

public class SalesAuditController {

    @FXML private DatePicker startDatePicker;
    @FXML private DatePicker endDatePicker;
    @FXML private TableView<SalesRecordFX> salesTable;
    @FXML private TableColumn<SalesRecordFX, Long> idCol;
    @FXML private TableColumn<SalesRecordFX, String> invoiceNoCol;
    @FXML private TableColumn<SalesRecordFX, LocalDate> invoiceDateCol;
    @FXML private TableColumn<SalesRecordFX, String> customerNameCol;
    @FXML private TableColumn<SalesRecordFX, BigDecimal> finalAmountCol;
    @FXML private TableColumn<SalesRecordFX, Void> actionsCol;
    @FXML private Label totalSalesAmountLabel, totalReturnedAmountLabel, finalAmountLabel;
    @FXML private Label totalOldGoldLabel, totalDueAmountLabel;
    @FXML private Label totalSalesAfterPaymentsLabel;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final String API_BASE_URL = ApiService.getBaseUrl();
    private final ApiService apiService = new ApiService();
    private final BigDecimal ZERO = BigDecimal.ZERO;

    @FXML
    public void initialize() {
        DateUtils.restrictFutureDates(startDatePicker);
        DateUtils.restrictFutureDates(endDatePicker);
        endDatePicker.setValue(LocalDate.now());
        startDatePicker.setValue(LocalDate.now().withDayOfMonth(1));
        setupTableColumns();
        addActionsToTable();
        loadSalesData();
    }

    private void setupTableColumns() {
        idCol.setCellValueFactory(c -> c.getValue().idProperty().asObject());
        invoiceNoCol.setCellValueFactory(c -> c.getValue().invoiceNoProperty());
        invoiceDateCol.setCellValueFactory(c -> c.getValue().invoiceDateProperty());
        customerNameCol.setCellValueFactory(c -> c.getValue().customerNameProperty());
        finalAmountCol.setCellValueFactory(c -> c.getValue().finalAmountProperty());
        NumberFormat nf = NumberFormat.getCurrencyInstance(new Locale("en", "IN"));
        finalAmountCol.setCellFactory(tc -> new TableCell<>() {
            @Override protected void updateItem(BigDecimal v, boolean e) {
                super.updateItem(v, e);
                setText(e || v == null ? null : nf.format(v));
            }
        });
    }

    @FXML
    private void handleFilter() {
        loadSalesData();
    }

    private void loadSalesData() {
        if (!AuthContext.isAuthenticated()) {
            showAlert(Alert.AlertType.ERROR, "Authentication Required", "Please log in to view sales data.");
            return;
        }

        LocalDate s = startDatePicker.getValue();
        LocalDate e = endDatePicker.getValue();

        if (s == null || e == null) {
            showAlert(Alert.AlertType.ERROR, "Invalid Date Range", "Please select both dates.");
            return;
        }

        String statusFilter = "Paid,Partially Paid,Pending,Cancelled,Partially Returned";
        String encodedStatus = statusFilter.replace(",", "%2C").replace(" ", "%20");

        String salesUrl = String.format("%s/sales?startDate=%s&endDate=%s&status=%s", API_BASE_URL, s, e, encodedStatus);

        HttpRequest salesReq = apiService.addAuthHeader(HttpRequest.newBuilder())
                .uri(URI.create(salesUrl)).GET().build();

        httpClient.sendAsync(salesReq, HttpResponse.BodyHandlers.ofString())
                .thenAccept(res -> {
                    if (res.statusCode() == 200) {
                        try {
                            SalesListResponse list = objectMapper.readValue(res.body(), SalesListResponse.class);
                            List<SalesRecordDto> records = list.getSalesRecords();

                            List<SalesRecordFX> fxList = records.stream().map(this::dtoToFx).collect(Collectors.toList());

                            BigDecimal net = records.stream().map(r -> Optional.ofNullable(r.getNetAmount()).orElse(ZERO))
                                    .reduce(ZERO, BigDecimal::add);

                            BigDecimal old = records.stream().map(r -> Optional.ofNullable(r.getOldGoldValue()).orElse(ZERO))
                                    .reduce(ZERO, BigDecimal::add);

                            BigDecimal due = records.stream().map(r -> Optional.ofNullable(r.getDueAmount()).orElse(ZERO))
                                    .reduce(ZERO, BigDecimal::add);

                            BigDecimal finalAmt = list.getTotalFinalAmount();
                            BigDecimal paidAmt = finalAmt.subtract(due);

                            fetchReturnTotal(s, e, finalAmt, net, old, due, paidAmt, fxList);

                        } catch (Exception ex) {
                            Platform.runLater(() -> showAlert(Alert.AlertType.ERROR, "Parsing Error", ex.getMessage()));
                        }
                    }
                });
    }

    private void fetchReturnTotal(LocalDate s, LocalDate e,
                                  BigDecimal finalAmt, BigDecimal net, BigDecimal old,
                                  BigDecimal due, BigDecimal paid, List<SalesRecordFX> fxList) {

        String url = String.format("%s/sales/returns/total?startDate=%s&endDate=%s", API_BASE_URL, s, e);

        HttpRequest req = apiService.addAuthHeader(HttpRequest.newBuilder())
                .uri(URI.create(url)).GET().build();

        httpClient.sendAsync(req, HttpResponse.BodyHandlers.ofString())
                .thenAccept(res -> {
                    BigDecimal returned = ZERO;
                    if (res.statusCode() == 200) {
                        try {
                            SalesReturnTotalAmountDto dto = objectMapper.readValue(res.body(), SalesReturnTotalAmountDto.class);
                            returned = Optional.ofNullable(dto.getTotalReturnedAmount()).orElse(ZERO);
                        } catch (Exception ignored) {}
                    }

                    BigDecimal retFinal = returned;

                    NumberFormat nf = NumberFormat.getCurrencyInstance(new Locale("en", "IN"));

                    BigDecimal finalReturned = retFinal;

                    Platform.runLater(() -> {
                        salesTable.setItems(FXCollections.observableArrayList(fxList));
                        totalSalesAmountLabel.setText(nf.format(net));
                        totalReturnedAmountLabel.setText(nf.format(finalReturned.abs()));
                        finalAmountLabel.setText(nf.format(finalAmt));
                        totalOldGoldLabel.setText(nf.format(old));
                        totalDueAmountLabel.setText(nf.format(due));
                        totalSalesAfterPaymentsLabel.setText(nf.format(paid));
                    });
                });
    }

    private void addActionsToTable() {
        actionsCol.setCellFactory(param -> new TableCell<>() {
            private final Button viewButton = new Button("View");
            private final Button editButton = new Button("Edit");
            private final HBox pane = new HBox(5, viewButton, editButton);

            {
                pane.setAlignment(Pos.CENTER);
                viewButton.setOnAction(event -> {
                    SalesRecordFX r = getTableView().getItems().get(getIndex());
                    openView(r.getId());
                });
                editButton.setOnAction(event -> {
                    SalesRecordFX r = getTableView().getItems().get(getIndex());
                    openEdit(r.getId());
                });
            }

            @Override
            protected void updateItem(Void item, boolean empty) {
                super.updateItem(item, empty);
                setGraphic(empty ? null : pane);
            }
        });
    }

    private void openView(Long id) {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/fxml/SalesDetailView.fxml"));
            Parent root = loader.load();
            SalesDetailController c = loader.getController();
            c.loadInvoiceData(id);
            Stage st = new Stage();
            st.setTitle("Invoice Details - " + id);
            st.initModality(Modality.APPLICATION_MODAL);
            st.setScene(new Scene(root));
            st.showAndWait();
        } catch (Exception ex) {
            showAlert(Alert.AlertType.ERROR, "Error", "Unable to open view.");
        }
    }

    private void openEdit(Long id) {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/fxml/SalesEditView.fxml"));
            Parent root = loader.load();
            SalesEditController c = loader.getController();
            c.loadInvoiceData(id);
            Stage st = new Stage();
            st.setTitle("Edit Invoice - " + id);
            st.initModality(Modality.APPLICATION_MODAL);
            st.setScene(new Scene(root));
            st.showAndWait();
            if (c.isSaved()) loadSalesData();
        } catch (Exception ex) {
            showAlert(Alert.AlertType.ERROR, "Error", "Unable to open edit.");
        }
    }

    private SalesRecordFX dtoToFx(SalesRecordDto d) {
        SalesRecordFX fx = new SalesRecordFX(
                d.getId(),
                d.getInvoiceNo(),
                d.getInvoiceDate(),
                d.getCustomerName(),
                Optional.ofNullable(d.getFinalAmount()).orElse(ZERO)
        );
        fx.setOldGoldValue(d.getOldGoldValue());
        fx.setDueAmount(d.getDueAmount());
        return fx;
    }

    @FXML
    private void handleDownload() {
        if (!AuthContext.isAuthenticated()) {
            showAlert(Alert.AlertType.ERROR, "Authentication Required", "Please log in to download.");
            return;
        }

        LocalDate s = startDatePicker.getValue();
        LocalDate e = endDatePicker.getValue();
        String status = "Paid,Partially Paid,Pending,Cancelled,Partially Returned";
        String encoded = status.replace(",", "%2C").replace(" ", "%20");
        String url = String.format("%s/sales/download?startDate=%s&endDate=%s&status=%s", API_BASE_URL, s, e, encoded);

        HttpRequest req = apiService.addAuthHeader(HttpRequest.newBuilder()).uri(URI.create(url)).GET().build();

        httpClient.sendAsync(req, HttpResponse.BodyHandlers.ofByteArray())
                .thenAccept(res -> {
                    if (res.statusCode() == 200) {
                        Platform.runLater(() -> saveExcel(res.body(), s, e));
                    } else {
                        Platform.runLater(() -> showAlert(Alert.AlertType.ERROR, "Error", "Download failed"));
                    }
                });
    }

    private void saveExcel(byte[] data, LocalDate s, LocalDate e) {
        FileChooser fc = new FileChooser();
        fc.setInitialFileName("sales_" + s + "_to_" + e + ".xlsx");
        fc.getExtensionFilters().add(new FileChooser.ExtensionFilter("Excel", "*.xlsx"));
        File file = fc.showSaveDialog(salesTable.getScene().getWindow());
        if (file != null) {
            try {
                Files.write(file.toPath(), data);
                showAlert(Alert.AlertType.INFORMATION, "Success", "File Saved");
            } catch (Exception ex) {
                showAlert(Alert.AlertType.ERROR, "Error", "Unable to save file");
            }
        }
    }

    private void showAlert(Alert.AlertType t, String h, String c) {
        Alert a = new Alert(t);
        a.setHeaderText(h);
        a.setContentText(c);
        a.showAndWait();
    }
}
