package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import org.nishgrid.clienterp.dto.ReturnRequestDTO;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.LocalDate;

public class ReturnSaleController {

    // @FXML private TextField returnIdField;

    @FXML private TextField invoiceIdField;
    @FXML private DatePicker returnDatePicker;
    @FXML private TextArea returnReasonArea;
    @FXML private TextField itemIdField;
    @FXML private Spinner<Integer> quantitySpinner;
    @FXML private TextField returnAmountField;
    @FXML private ComboBox<String> refundModeBox;
    @FXML private TextField handledByField;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final String API_BASE_URL = "http://localhost:8080/api/returns";

    @FXML
    public void initialize() {
        // Set default date to today
        returnDatePicker.setValue(LocalDate.now());

        // Initialize quantity spinner
        SpinnerValueFactory.IntegerSpinnerValueFactory valueFactory = new SpinnerValueFactory.IntegerSpinnerValueFactory(1, 1000, 1);
        quantitySpinner.setValueFactory(valueFactory);
        quantitySpinner.setEditable(true);

        itemIdField.setPromptText("Enter the ID of the specific item sold");
    }

    @FXML
    private void handleSubmitReturn() {
        try {
            ReturnRequestDTO dto = new ReturnRequestDTO();
            dto.setInvoiceId(Long.parseLong(invoiceIdField.getText()));
            dto.setSalesItemId(Long.parseLong(itemIdField.getText()));
            dto.setReturnDate(returnDatePicker.getValue());
            dto.setReturnReason(returnReasonArea.getText());
            dto.setQuantity(quantitySpinner.getValue());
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
                    .thenAccept(response -> {
                        Platform.runLater(() -> {
                            if (response.statusCode() == 201) {
                                showAlert(Alert.AlertType.INFORMATION, "Success", "Return processed successfully!");
                                resetForm(); // Call the new reset method here
                            } else {
                                showAlert(Alert.AlertType.ERROR, "Error", "Failed to process return. Server responded with: " + response.statusCode() + "\n" + response.body());
                            }
                        });
                    }).exceptionally(e -> {
                        Platform.runLater(() -> showAlert(Alert.AlertType.ERROR, "Connection Error", "Could not connect to the server: " + e.getMessage()));
                        return null;
                    });

        } catch (NumberFormatException e) {
            showAlert(Alert.AlertType.ERROR, "Invalid Input", "Please enter valid numbers for ID and Amount fields.");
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

    /**
     * Resets all form fields to their default state.
     */
    private void resetForm() {
        invoiceIdField.clear();
        itemIdField.clear();
        returnReasonArea.clear();
        returnAmountField.clear();
        handledByField.clear();

        // Reset controls to their initial values from the initialize() method
        returnDatePicker.setValue(LocalDate.now());
        quantitySpinner.getValueFactory().setValue(1);
        refundModeBox.setValue("Cash"); // Or use refundModeBox.getSelectionModel().clearSelection();
    }
}