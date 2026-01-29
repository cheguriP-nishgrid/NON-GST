package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.stage.Stage;
import org.nishgrid.clienterp.dto.SaleUpdateDTO;
import org.nishgrid.clienterp.dto.SalesInvoiceDto;
import org.nishgrid.clienterp.service.ApiService;
import org.nishgrid.clienterp.util.AuthContext;

import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;

public class SalesEditController {

    @FXML private Label invoiceNoLabel;
    @FXML private DatePicker invoiceDatePicker;
    @FXML private TextField paymentModeField;
    @FXML private ComboBox<String> statusComboBox;
    @FXML private TextArea remarksArea;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final ApiService apiService = new ApiService();
    private Long currentInvoiceId;
    private boolean saved = false;

    @FXML
    public void initialize() {
        // Status options should reflect the possibilities for an existing invoice, often limited to CANCELLED or status changes handled by the backend service based on payment/return state.
        statusComboBox.setItems(FXCollections.observableArrayList( "CANCELLED"));
    }

    public void loadInvoiceData(Long invoiceId) {
        if (!AuthContext.isAuthenticated()) {
            showAlert("Authentication Error", "Please log in to load invoice data.");
            return;
        }

        this.currentInvoiceId = invoiceId;
        String url = ApiService.getBaseUrl() + "/sales/" + invoiceId;

        // FIX: Add Authorization header
        HttpRequest request = apiService.addAuthHeader(HttpRequest.newBuilder())
                .uri(URI.create(url)).GET().build();

        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenAccept(response -> {
                    if (response.statusCode() == 200) {
                        try {
                            SalesInvoiceDto invoice = objectMapper.readValue(response.body(), SalesInvoiceDto.class);
                            Platform.runLater(() -> populateForm(invoice));
                        } catch (IOException e) {
                            e.printStackTrace();
                            Platform.runLater(() -> showAlert("Data Error", "Failed to parse invoice details."));
                        }
                    } else {
                        Platform.runLater(() -> showAlert("Load Failed", "Server returned status: " + response.statusCode()));
                    }
                })
                .exceptionally(e -> {
                    Platform.runLater(() -> showAlert("Network Error", "Could not connect to server."));
                    return null;
                });
    }

    private void populateForm(SalesInvoiceDto invoice) {
        invoiceNoLabel.setText(invoice.getInvoiceNo());
        invoiceDatePicker.setValue(invoice.getInvoiceDate());
        paymentModeField.setText(invoice.getPaymentMode());
        // Select the current status if it exists in the ComboBox options
        if (statusComboBox.getItems().contains(invoice.getStatus())) {
            statusComboBox.setValue(invoice.getStatus());
        }
        remarksArea.setText(invoice.getRemarks());
    }

    @FXML
    private void handleSave() {
        if (!AuthContext.isAuthenticated()) {
            showAlert("Authentication Error", "Please log in to save changes.");
            return;
        }

        SaleUpdateDTO updateDto = new SaleUpdateDTO();
        updateDto.setInvoiceDate(invoiceDatePicker.getValue());
        updateDto.setPaymentMode(paymentModeField.getText());
       
        updateDto.setStatus(statusComboBox.getValue());
        updateDto.setRemarks(remarksArea.getText());

        try {
            String requestBody = objectMapper.writeValueAsString(updateDto);
            String url = ApiService.getBaseUrl() + "/sales/" + currentInvoiceId;

            // FIX: Add Authorization header
            HttpRequest request = apiService.addAuthHeader(HttpRequest.newBuilder())
                    .uri(URI.create(url))
                    .header("Content-Type", "application/json")
                    .PUT(HttpRequest.BodyPublishers.ofString(requestBody))
                    .build();

            httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                    .thenAccept(response -> Platform.runLater(() -> {
                        if (response.statusCode() == 200) {
                            this.saved = true;
                            showAlert("Success", "Invoice updated successfully!");
                            handleCancel();
                        } else {
                            showAlert("Update Failed", "Server says: " + response.body());
                        }
                    }))
                    .exceptionally(e -> {
                        Platform.runLater(() -> showAlert("Network Error", "Could not connect to server: " + e.getMessage()));
                        return null;
                    });
        } catch (Exception e) {
            e.printStackTrace();
            showAlert("Client Error", "An error occurred while preparing the request.");
        }
    }

    public boolean isSaved() {
        return saved;
    }

    @FXML
    private void handleCancel() {
        Stage stage = (Stage) invoiceNoLabel.getScene().getWindow();
        stage.close();
    }

    private void showAlert(String title, String content) {
        Alert alert = new Alert(Alert.AlertType.ERROR);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(content);
        alert.showAndWait();
    }
}