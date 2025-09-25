package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.util.StringConverter;
import org.nishgrid.clienterp.dto.CustomerDTO;
import org.nishgrid.clienterp.dto.ExchangeRequestDTO;
import org.nishgrid.clienterp.dto.InvoiceSelectionDTO;
import org.nishgrid.clienterp.dto.SalesItemSelectionDTO;
import org.nishgrid.clienterp.service.ApiService;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.LocalDate;
import java.util.List;

public class ExchangeItemController {

    @FXML private ComboBox<CustomerDTO> customerComboBox;
    @FXML private ComboBox<InvoiceSelectionDTO> invoiceComboBox;
    @FXML private ComboBox<SalesItemSelectionDTO> returnItemComboBox;
    @FXML private ComboBox<SalesItemSelectionDTO> newItemComboBox;
    @FXML private Spinner<Double> differenceAmountSpinner;
    @FXML private DatePicker exchangeDatePicker;
    @FXML private TextArea remarksArea;
    @FXML private TextField handledByField;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final String API_BASE_URL = ApiService.getBaseUrl() + "/exchanges";

    @FXML
    public void initialize() {
        configureComboBoxes();
        loadInitialData();

        exchangeDatePicker.setValue(LocalDate.now());
        SpinnerValueFactory.DoubleSpinnerValueFactory valueFactory =
                new SpinnerValueFactory.DoubleSpinnerValueFactory(-1000000.0, 1000000.0, 0.0, 0.01);
        differenceAmountSpinner.setValueFactory(valueFactory);
        differenceAmountSpinner.setEditable(true);
    }

    private void configureComboBoxes() {
        // Converters to display names in dropdowns
        customerComboBox.setConverter(createStringConverter(CustomerDTO::getName));
        invoiceComboBox.setConverter(createStringConverter(InvoiceSelectionDTO::getInvoiceNo));
        returnItemComboBox.setConverter(createStringConverter(SalesItemSelectionDTO::getName));
        newItemComboBox.setConverter(createStringConverter(SalesItemSelectionDTO::getName));

        // Cascading logic: When an invoice is selected, load its items
        invoiceComboBox.getSelectionModel().selectedItemProperty().addListener((obs, oldVal, newVal) -> {
            if (newVal != null) {
                loadReturnableItems(newVal.getId());
            } else {
                returnItemComboBox.getItems().clear();
            }
        });
    }

    private void loadInitialData() {
        loadData(ApiService.getBaseUrl() + "/customers/selection", new TypeReference<List<CustomerDTO>>() {}, customerComboBox);
        loadData(ApiService.getBaseUrl() + "/invoices/selection", new TypeReference<List<InvoiceSelectionDTO>>() {}, invoiceComboBox);
        loadData(ApiService.getBaseUrl() + "/items/selection", new TypeReference<List<SalesItemSelectionDTO>>() {}, newItemComboBox);
    }

    private void loadReturnableItems(Long invoiceId) {
        String url = ApiService.getBaseUrl() + "/invoices/" + invoiceId + "/items";
        loadData(url, new TypeReference<List<SalesItemSelectionDTO>>() {}, returnItemComboBox);
    }

    private <T> void loadData(String url, TypeReference<List<T>> typeRef, ComboBox<T> comboBox) {
        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(url)).GET().build();
        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenApply(HttpResponse::body)
                .thenAccept(body -> {
                    try {
                        List<T> data = objectMapper.readValue(body, typeRef);
                        Platform.runLater(() -> comboBox.setItems(FXCollections.observableArrayList(data)));
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                });
    }

    @FXML
    private void handleSubmitExchange() {
        try {
            ExchangeRequestDTO dto = new ExchangeRequestDTO();
            dto.setOriginalInvoiceId(getComboBoxId(invoiceComboBox, "Original Invoice"));
            dto.setReturnItemId(getComboBoxId(returnItemComboBox, "Item to Return"));
            dto.setNewItemId(getComboBoxId(newItemComboBox, "New Item"));
            dto.setCustomerId(getComboBoxId(customerComboBox, "Customer"));
            dto.setDifferenceAmount(differenceAmountSpinner.getValue());
            dto.setExchangeDate(exchangeDatePicker.getValue());
            dto.setRemarks(remarksArea.getText());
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
                            showAlert(Alert.AlertType.INFORMATION, "Success", "Exchange processed successfully!");
                            resetForm();
                        } else {
                            showAlert(Alert.AlertType.ERROR, "Error", "Failed to process exchange: " + response.body());
                        }
                    }));
        } catch (Exception e) {
            showAlert(Alert.AlertType.ERROR, "Error", e.getMessage());
        }
    }

    private void resetForm() {
        customerComboBox.getSelectionModel().clearSelection();
        invoiceComboBox.getSelectionModel().clearSelection();
        returnItemComboBox.getItems().clear();
        newItemComboBox.getSelectionModel().clearSelection();
        remarksArea.clear();
        handledByField.clear();
        differenceAmountSpinner.getValueFactory().setValue(0.0);
        exchangeDatePicker.setValue(LocalDate.now());
    }

    private void showAlert(Alert.AlertType type, String title, String message) {
        Alert alert = new Alert(type);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }

    // Helper method to create StringConverters easily
    private <T> StringConverter<T> createStringConverter(java.util.function.Function<T, String> nameExtractor) {
        return new StringConverter<T>() {
            @Override public String toString(T object) { return object == null ? null : nameExtractor.apply(object); }
            @Override public T fromString(String string) { return null; }
        };
    }

    // Helper method to safely get ID from ComboBox selection
    private Long getComboBoxId(ComboBox<?> comboBox, String fieldName) {
        Object selected = comboBox.getSelectionModel().getSelectedItem();
        if (selected == null) {
            throw new IllegalArgumentException(fieldName + " must be selected.");
        }
        if (selected instanceof CustomerDTO) return ((CustomerDTO) selected).getId();
        if (selected instanceof InvoiceSelectionDTO) return ((InvoiceSelectionDTO) selected).getId();
        if (selected instanceof SalesItemSelectionDTO) return ((SalesItemSelectionDTO) selected).getId();
        return null;
    }
}