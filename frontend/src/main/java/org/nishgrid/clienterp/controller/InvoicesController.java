package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.layout.GridPane;
import javafx.scene.layout.HBox;
import javafx.stage.FileChooser;
import javafx.util.Callback;
import org.nishgrid.clienterp.dto.InvoiceRowDTO;
import org.nishgrid.clienterp.dto.PaymentRequestDTO;
import org.nishgrid.clienterp.model.InvoiceRow;

import java.awt.Desktop;
import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class InvoicesController {

    @FXML private TextField searchField;
    @FXML private TableView<InvoiceRow> invoiceTable;
    @FXML private TableColumn<InvoiceRow, String> invoiceNoCol;
    @FXML private TableColumn<InvoiceRow, String> customerCol;
    @FXML private TableColumn<InvoiceRow, LocalDate> dateCol;
    @FXML private TableColumn<InvoiceRow, String> salesTypeCol;
    @FXML private TableColumn<InvoiceRow, String> paymentModeCol;
    @FXML private TableColumn<InvoiceRow, Double> amountCol;
    @FXML private TableColumn<InvoiceRow, Double> netAmountCol;
    @FXML private TableColumn<InvoiceRow, String> statusCol;
    @FXML private TableColumn<InvoiceRow, Void> actionCol;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final String API_BASE_URL = "http://localhost:8080/api/invoices";

    @FXML
    public void initialize() {
        invoiceNoCol.setCellValueFactory(data -> data.getValue().invoiceNoProperty());
        customerCol.setCellValueFactory(data -> data.getValue().customerNameProperty());
        dateCol.setCellValueFactory(data -> data.getValue().invoiceDateProperty());
        salesTypeCol.setCellValueFactory(data -> data.getValue().salesTypeProperty());
        paymentModeCol.setCellValueFactory(data -> data.getValue().paymentModeProperty());
        amountCol.setCellValueFactory(data -> data.getValue().totalAmountProperty().asObject());
        netAmountCol.setCellValueFactory(data -> data.getValue().netAmountProperty().asObject());
        statusCol.setCellValueFactory(data -> data.getValue().statusProperty());
        actionCol.setCellFactory(createActionButtons());

        loadInvoices(null);
    }

    private void loadInvoices(String keyword) {
        String url = API_BASE_URL;
        if (keyword != null && !keyword.trim().isEmpty()) {
            url += "?search=" + keyword.trim();
        }

        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(url)).GET().build();
        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenApply(HttpResponse::body)
                .thenAccept(body -> {
                    try {
                        List<InvoiceRowDTO> dtoList = objectMapper.readValue(body, new TypeReference<>() {});
                        List<InvoiceRow> fxList = dtoList.stream()
                                .map(dto -> new InvoiceRow(
                                        dto.getId(), dto.getInvoiceNo(), dto.getCustomerName(), dto.getInvoiceDate(),
                                        dto.getSalesType(), dto.getPaymentMode(), dto.getTotalAmount(),
                                        dto.getNetAmount(), dto.getStatus()))
                                .collect(Collectors.toList());
                        Platform.runLater(() -> invoiceTable.setItems(FXCollections.observableArrayList(fxList)));
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                });
    }

    @FXML
    private void handleSearch() {
        loadInvoices(searchField.getText());
    }

    private void showAddPaymentDialog(InvoiceRow row) {
        Dialog<PaymentRequestDTO> dialog = new Dialog<>();
        dialog.setTitle("Add Payment for Invoice: " + row.getInvoiceNo());

        TextField amountField = new TextField();
        ComboBox<String> modeBox = new ComboBox<>(FXCollections.observableArrayList("Cash", "UPI", "Card", "Bank"));
        modeBox.getSelectionModel().selectFirst();
        TextField refField = new TextField();
        TextField receivedByField = new TextField();

        GridPane grid = new GridPane();
        grid.setHgap(10);
        grid.setVgap(10);
        grid.addRow(0, new Label("Amount:"), amountField);
        grid.addRow(1, new Label("Mode:"), modeBox);
        grid.addRow(2, new Label("Reference No:"), refField);
        grid.addRow(3, new Label("Received By:"), receivedByField);

        dialog.getDialogPane().setContent(grid);
        dialog.getDialogPane().getButtonTypes().addAll(ButtonType.OK, ButtonType.CANCEL);

        dialog.setResultConverter(btn -> {
            if (btn == ButtonType.OK) {
                try {
                    PaymentRequestDTO dto = new PaymentRequestDTO();
                    dto.setAmount(Double.parseDouble(amountField.getText()));
                    dto.setMode(modeBox.getValue());
                    dto.setReferenceNo(refField.getText());
                    dto.setReceivedBy(receivedByField.getText());
                    dto.setPaymentDate(LocalDate.now());
                    return dto;
                } catch (NumberFormatException e) {
                    showAlert("Invalid amount entered.");
                    return null;
                }
            }
            return null;
        });

        Optional<PaymentRequestDTO> result = dialog.showAndWait();
        result.ifPresent(dto -> {
            try {
                String requestBody = objectMapper.writeValueAsString(dto);
                HttpRequest request = HttpRequest.newBuilder()
                        .uri(URI.create(API_BASE_URL + "/" + row.getId() + "/payments"))
                        .header("Content-Type", "application/json")
                        .POST(HttpRequest.BodyPublishers.ofString(requestBody))
                        .build();

                httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                        .thenAccept(response -> {
                            if (response.statusCode() == 200) {
                                Platform.runLater(() -> {
                                    showAlert("Payment added successfully!");
                                    loadInvoices(null);
                                });
                            } else {
                                Platform.runLater(() -> showAlert("Failed to add payment."));
                            }
                        });
            } catch (Exception e) {
                e.printStackTrace();
            }
        });
    }

    private void printInvoice(InvoiceRow row) {
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(API_BASE_URL + "/" + row.getId() + "/print"))
                .GET()
                .build();

        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofByteArray())
                .thenAccept(response -> {
                    if (response.statusCode() == 200) {
                        try {
                            Path tempFile = Files.createTempFile("invoice-" + row.getInvoiceNo() + "-", ".pdf");
                            Files.write(tempFile, response.body());
                            openOrSavePdfInBackground(tempFile.toFile(), row.getInvoiceNo());
                        } catch (IOException e) {
                            e.printStackTrace();
                            Platform.runLater(() -> showAlert("Error creating temporary file."));
                        }
                    } else {
                        Platform.runLater(() -> showAlert("Failed to generate invoice PDF."));
                    }
                });
    }

    private void openOrSavePdfInBackground(File tempFile, String invoiceNo) {
        try {
            if (Desktop.isDesktopSupported()) {
                Desktop.getDesktop().open(tempFile);
            } else {
                Platform.runLater(() -> {
                    showAlert("Could not open PDF automatically. Please save the file.");
                    showSaveDialog(tempFile, invoiceNo);
                });
            }
        } catch (IOException e) {
            e.printStackTrace();
            Platform.runLater(() -> {
                showAlert("Could not open the PDF automatically. Please save the file.");
                showSaveDialog(tempFile, invoiceNo);
            });
        }
    }

    private void showSaveDialog(File tempFile, String invoiceNo) {
        FileChooser fileChooser = new FileChooser();
        fileChooser.setTitle("Save Invoice PDF");
        fileChooser.setInitialFileName("Invoice-" + invoiceNo + ".pdf");
        FileChooser.ExtensionFilter extFilter = new FileChooser.ExtensionFilter("PDF files (*.pdf)", "*.pdf");
        fileChooser.getExtensionFilters().add(extFilter);

        File destFile = fileChooser.showSaveDialog(invoiceTable.getScene().getWindow());

        if (destFile != null) {
            new Thread(() -> {
                try {
                    Files.copy(tempFile.toPath(), destFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
                    Platform.runLater(() -> showAlert("Invoice saved successfully to " + destFile.getAbsolutePath()));
                } catch (IOException ex) {
                    ex.printStackTrace();
                    Platform.runLater(() -> showAlert("Error saving file: " + ex.getMessage()));
                }
            }).start();
        }
    }

    private Callback<TableColumn<InvoiceRow, Void>, TableCell<InvoiceRow, Void>> createActionButtons() {
        return param -> new TableCell<>() {
            private final Button printBtn = new Button("Print");
            private final Button payBtn = new Button("Add Payment");
            private final HBox hBox = new HBox(5, printBtn, payBtn);

            {
                printBtn.setOnAction(e -> {
                    InvoiceRow row = getTableRow().getItem();
                    if (row != null) {
                        printInvoice(row);
                    }
                });
                payBtn.setOnAction(e -> {
                    InvoiceRow row = getTableRow().getItem();
                    if (row != null) {
                        showAddPaymentDialog(row);
                    }
                });
            }

            @Override
            protected void updateItem(Void item, boolean empty) {
                super.updateItem(item, empty);
                if (empty) {
                    setGraphic(null);
                } else {
                    setGraphic(hBox);
                }
            }
        };
    }

    private void showAlert(String msg) {
        Alert alert = new Alert(Alert.AlertType.INFORMATION, msg);
        alert.showAndWait();
    }
}