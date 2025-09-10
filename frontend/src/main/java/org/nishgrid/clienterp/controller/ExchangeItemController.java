package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import org.nishgrid.clienterp.dto.ExchangeRequestDTO;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.LocalDate;

public class ExchangeItemController {



    @FXML private TextField originalInvoiceIdField;
    @FXML private TextField returnItemIdField;
    @FXML private TextField newItemIdField;
    @FXML private Spinner<Double> differenceAmountSpinner;
    @FXML private DatePicker exchangeDatePicker;
    @FXML private TextField customerIdField;
    @FXML private TextArea remarksArea;
    @FXML private TextField handledByField;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final String API_BASE_URL = "http://localhost:8080/api/exchanges";

    @FXML
    public void initialize() {
        // All references to exchangeIdField have been removed from this method.
        exchangeDatePicker.setValue(LocalDate.now());

        SpinnerValueFactory.DoubleSpinnerValueFactory valueFactory =
                new SpinnerValueFactory.DoubleSpinnerValueFactory(-1000000.0, 1000000.0, 0.0, 0.01);
        differenceAmountSpinner.setValueFactory(valueFactory);
        differenceAmountSpinner.setEditable(true);
    }

    @FXML
    private void handleSubmitExchange() {
        // The submission logic is already correct as it doesn't use exchangeIdField.
        // No changes needed here.
        try {
            ExchangeRequestDTO dto = new ExchangeRequestDTO();
            dto.setOriginalInvoiceId(Long.parseLong(originalInvoiceIdField.getText()));
            dto.setReturnItemId(Long.parseLong(returnItemIdField.getText()));
            dto.setNewItemId(Long.parseLong(newItemIdField.getText()));
            dto.setDifferenceAmount(differenceAmountSpinner.getValue());
            dto.setExchangeDate(exchangeDatePicker.getValue());
            dto.setCustomerId(Long.parseLong(customerIdField.getText()));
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
                            showAlert(Alert.AlertType.ERROR, "Error", "Failed to process exchange. Server responded with: " + response.statusCode() + "\n" + response.body());
                        }
                    })).exceptionally(e -> {
                        Platform.runLater(() -> showAlert(Alert.AlertType.ERROR, "Connection Error", "Could not connect to the server: " + e.getMessage()));
                        return null;
                    });

        } catch (NumberFormatException e) {
            showAlert(Alert.AlertType.ERROR, "Invalid Input", "Please ensure all ID fields contain valid numbers.");
        } catch (Exception e) {
            showAlert(Alert.AlertType.ERROR, "Error", "An unexpected error occurred: " + e.getMessage());
        }
    }

    private void resetForm() {
        originalInvoiceIdField.clear();
        returnItemIdField.clear();
        newItemIdField.clear();
        customerIdField.clear();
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
}