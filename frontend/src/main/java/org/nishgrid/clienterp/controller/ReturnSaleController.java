package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.util.StringConverter;
import org.nishgrid.clienterp.dto.InvoiceSelectionDTO;
import org.nishgrid.clienterp.dto.ReturnRequestDTO;
import org.nishgrid.clienterp.dto.SalesItemSelectionDTO;
import org.nishgrid.clienterp.service.ApiService;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.LocalDate;
import java.util.List;

public class ReturnSaleController {

    @FXML private ComboBox<InvoiceSelectionDTO> invoiceComboBox;
    @FXML private ComboBox<SalesItemSelectionDTO> itemComboBox;
    @FXML private DatePicker returnDatePicker;
    @FXML private TextArea returnReasonArea;
    @FXML private Spinner<Integer> quantitySpinner;
    @FXML private TextField returnAmountField;
    @FXML private ComboBox<String> refundModeBox;
    @FXML private TextField handledByField;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final String API_BASE_URL = ApiService.getBaseUrl() + "/returns";
    private final String INVOICES_API_URL = ApiService.getBaseUrl() + "/invoices/selection?status=Paid";

    @FXML
    public void initialize() {
        configureComboBoxes();
        loadInvoices();
        returnDatePicker.setValue(LocalDate.now());
        SpinnerValueFactory<Integer> valueFactory = new SpinnerValueFactory.IntegerSpinnerValueFactory(1, 1000, 1);
        quantitySpinner.setValueFactory(valueFactory);
        quantitySpinner.setEditable(true);
        refundModeBox.setItems(FXCollections.observableArrayList("Cash", "Bank Transfer", "Wallet"));
        refundModeBox.setValue("Cash");
    }

    private void configureComboBoxes() {
        invoiceComboBox.setConverter(new StringConverter<>() {
            @Override
            public String toString(InvoiceSelectionDTO invoice) { return invoice == null ? null : invoice.getInvoiceNo(); }
            @Override
            public InvoiceSelectionDTO fromString(String string) { return null; }
        });

        itemComboBox.setConverter(new StringConverter<>() {
            @Override
            public String toString(SalesItemSelectionDTO item) { return item == null ? null : item.getName(); }
            @Override
            public SalesItemSelectionDTO fromString(String string) { return null; }
        });

        invoiceComboBox.getSelectionModel().selectedItemProperty().addListener((obs, oldVal, newVal) -> {
            if (newVal != null && newVal.getId() != null) {
                loadItemsForInvoice(newVal.getId());
            } else {
                itemComboBox.getItems().clear();
                resetQuantitySpinner();
            }
        });

        itemComboBox.getSelectionModel().selectedItemProperty().addListener((obs, oldVal, newVal) -> {
            if (newVal != null) {
                int maxQty = newVal.getQuantityRemaining();
                SpinnerValueFactory<Integer> valueFactory = new SpinnerValueFactory.IntegerSpinnerValueFactory(1, maxQty, 1);
                quantitySpinner.setValueFactory(valueFactory);
            }
        });
    }

    private void resetQuantitySpinner() {
        SpinnerValueFactory<Integer> valueFactory = new SpinnerValueFactory.IntegerSpinnerValueFactory(1, 1000, 1);
        quantitySpinner.setValueFactory(valueFactory);
    }

    private void loadInvoices() {
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(INVOICES_API_URL))
                .GET().build();

        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenApply(HttpResponse::body)
                .thenAccept(body -> {
                    Platform.runLater(() -> {
                        try {
                            if (body == null || body.isEmpty()) {
                                showAlert(Alert.AlertType.INFORMATION, "No Invoices", "No paid invoices found.");
                                return;
                            }

                            List<InvoiceSelectionDTO> invoices =
                                    objectMapper.readValue(body, new TypeReference<List<InvoiceSelectionDTO>>() {});

                            if (invoices != null && !invoices.isEmpty()) {
                                invoiceComboBox.setItems(FXCollections.observableArrayList(invoices));
                            }

                        } catch (Exception e) {
                            e.printStackTrace();
                            showAlert(Alert.AlertType.ERROR, "Error", "Failed to load invoices.");
                        }
                    });
                })
                .exceptionally(e -> {
                    Platform.runLater(() -> showAlert(Alert.AlertType.ERROR, "Connection Error",
                            "Cannot connect to server: " + e.getMessage()));
                    return null;
                });
    }

    private void loadItemsForInvoice(Long invoiceId) {
        String url = ApiService.getBaseUrl() + "/invoices/" + invoiceId + "/items/not-returned";
        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(url)).GET().build();

        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenApply(HttpResponse::body)
                .thenAccept(body -> {
                    Platform.runLater(() -> {
                        try {
                            if (body == null || body.isEmpty()) {
                                itemComboBox.getItems().clear();
                                resetQuantitySpinner();
                                showAlert(Alert.AlertType.INFORMATION, "No Items", "No returnable items for this invoice.");
                                return;
                            }

                            ApiResponse<List<SalesItemSelectionDTO>> response =
                                    objectMapper.readValue(body, new TypeReference<>() {});

                            List<SalesItemSelectionDTO> items = response.getData();
                            if (items == null || items.isEmpty()) {
                                itemComboBox.getItems().clear();
                                resetQuantitySpinner();
                                showAlert(Alert.AlertType.INFORMATION, "No Items", "No returnable items for this invoice.");
                            } else {
                                itemComboBox.setItems(FXCollections.observableArrayList(items));
                                itemComboBox.getSelectionModel().clearSelection();
                                resetQuantitySpinner();
                            }

                        } catch (Exception e) {
                            e.printStackTrace();
                            showAlert(Alert.AlertType.ERROR, "Error", "Failed to load items for invoice.");
                        }
                    });
                })
                .exceptionally(e -> {
                    Platform.runLater(() -> showAlert(Alert.AlertType.ERROR, "Connection Error",
                            "Cannot connect to server: " + e.getMessage()));
                    return null;
                });
    }

    @FXML
    private void handleSubmitReturn() {
        InvoiceSelectionDTO selectedInvoice = invoiceComboBox.getSelectionModel().getSelectedItem();
        SalesItemSelectionDTO selectedItem = itemComboBox.getSelectionModel().getSelectedItem();

        if (selectedInvoice == null || selectedItem == null) {
            showAlert(Alert.AlertType.ERROR, "Invalid Input", "Please select both an invoice and an item.");
            return;
        }

        try {
            int quantity = quantitySpinner.getValue();
            if (quantity <= 0 || quantity > selectedItem.getQuantityRemaining()) {
                showAlert(Alert.AlertType.ERROR, "Invalid Quantity", "Please enter a valid return quantity.");
                return;
            }

            ReturnRequestDTO dto = new ReturnRequestDTO();
            dto.setInvoiceId(selectedInvoice.getId());
            dto.setSalesItemId(selectedItem.getId());
            dto.setReturnDate(returnDatePicker.getValue());
            dto.setReturnReason(returnReasonArea.getText());
            dto.setQuantity(quantity);
            dto.setReturnAmount(Double.parseDouble(returnAmountField.getText()));
            dto.setRefundMode(refundModeBox.getValue());
            dto.setHandledBy(handledByField.getText());

            String requestBody = objectMapper.writeValueAsString(dto);

            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(API_BASE_URL))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(requestBody))
                    .build();

            httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                    .thenAccept(response -> Platform.runLater(() -> {
                        if (response.statusCode() == 201) {
                            showAlert(Alert.AlertType.INFORMATION, "Success", "Return processed successfully!");
                            resetForm();
                        } else {
                            showAlert(Alert.AlertType.ERROR, "Error", "Failed to process return. Server: "
                                    + response.statusCode() + "\n" + response.body());
                        }
                    })).exceptionally(e -> {
                        Platform.runLater(() -> showAlert(Alert.AlertType.ERROR, "Connection Error",
                                "Could not connect to the server: " + e.getMessage()));
                        return null;
                    });

        } catch (NumberFormatException e) {
            showAlert(Alert.AlertType.ERROR, "Invalid Input", "Please enter a valid number for the Amount field.");
        } catch (Exception e) {
            showAlert(Alert.AlertType.ERROR, "Error", "An unexpected error occurred: " + e.getMessage());
        }
    }

    private void showAlert(Alert.AlertType alertType, String title, String message) {
        Alert alert = new Alert(alertType);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }

    private void resetForm() {
        invoiceComboBox.getSelectionModel().clearSelection();
        itemComboBox.getItems().clear();
        returnReasonArea.clear();
        returnAmountField.clear();
        handledByField.clear();
        returnDatePicker.setValue(LocalDate.now());
        quantitySpinner.getValueFactory().setValue(1);
        refundModeBox.setValue("Cash");
    }

    public static class ApiResponse<T> {
        private boolean success;
        private String message;
        private T data;
        public boolean isSuccess() { return success; }
        public void setSuccess(boolean success) { this.success = success; }
        public String getMessage() { return message; }
        public void setMessage(String message) { this.message = message; }
        public T getData() { return data; }
        public void setData(T data) { this.data = data; }
    }
}
