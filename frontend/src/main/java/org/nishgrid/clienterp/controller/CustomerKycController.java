package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import org.nishgrid.clienterp.dto.CustomerKycDTO;
import org.nishgrid.clienterp.model.CustomerKyc;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class CustomerKycController {

    @FXML private TextField customerIdField, panField, aadhaarField, photoPathField, verifiedByField, verifiedOnField;
    @FXML private TextArea remarksField;
    @FXML private TableView<CustomerKyc> kycTable;
    @FXML private TableColumn<CustomerKyc, Integer> idCol, customerCol;
    @FXML private TableColumn<CustomerKyc, String> panCol, aadhaarCol, verifiedCol, verifiedOnCol, remarksCol;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final String API_BASE_URL = "http://localhost:8080/api/kyc";
    private final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    @FXML
    public void initialize() {
        idCol.setCellValueFactory(data -> data.getValue().kycIdProperty().asObject());
        customerCol.setCellValueFactory(data -> data.getValue().customerIdProperty().asObject());
        panCol.setCellValueFactory(data -> data.getValue().panNumberProperty());
        aadhaarCol.setCellValueFactory(data -> data.getValue().aadhaarNumberProperty());
        verifiedCol.setCellValueFactory(data -> data.getValue().verifiedByProperty());
        verifiedOnCol.setCellValueFactory(data -> data.getValue().verifiedOnProperty());
        remarksCol.setCellValueFactory(data -> data.getValue().remarksProperty());

        // Add a listener to populate the form when a row is selected
        kycTable.getSelectionModel().selectedItemProperty().addListener(
                (obs, oldSelection, newSelection) -> {
                    if (newSelection != null) {
                        populateForm(newSelection);
                    }
                });

        loadAllKycData();
    }

    private void loadAllKycData() {
        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(API_BASE_URL)).GET().build();
        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenApply(HttpResponse::body)
                .thenAccept(body -> {
                    try {
                        List<CustomerKycDTO> dtoList = objectMapper.readValue(body, new TypeReference<>() {});
                        List<CustomerKyc> fxList = dtoList.stream()
                                .map(dto -> new CustomerKyc(
                                        dto.getKycId().intValue(),
                                        dto.getCustomerId().intValue(),
                                        dto.getPanNumber(),
                                        dto.getAadhaarNumber(),
                                        dto.getPhotoPath(),
                                        dto.getVerifiedBy(),
                                        dto.getVerifiedOn() != null ? dto.getVerifiedOn().format(formatter) : "",
                                        dto.getRemarks()
                                ))
                                .collect(Collectors.toList());
                        Platform.runLater(() -> {
                            kycTable.setItems(FXCollections.observableArrayList(fxList));
                            clearForm();
                        });
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                });
    }

    @FXML
    private void handleAdd() {
        try {
            Long customerId = Long.parseLong(customerIdField.getText());
            CustomerKycDTO dto = createDtoFromForm();
            if (dto == null) return;

            String requestBody = objectMapper.writeValueAsString(dto);
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(API_BASE_URL + "/" + customerId))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(requestBody))
                    .build();

            sendRequestAndRefresh(request, "KYC added successfully!");
        } catch (Exception e) {
            showAlert(Alert.AlertType.ERROR, "Error", "Failed to add KYC: " + e.getMessage());
        }
    }

    @FXML
    private void handleEdit() {
        CustomerKyc selectedKyc = kycTable.getSelectionModel().getSelectedItem();
        if (selectedKyc == null) {
            showAlert(Alert.AlertType.WARNING, "Selection Required", "Please select a KYC record from the table to update.");
            return;
        }
        try {
            long customerId = selectedKyc.customerIdProperty().get();
            CustomerKycDTO dto = createDtoFromForm();
            if (dto == null) return;

            String requestBody = objectMapper.writeValueAsString(dto);
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(API_BASE_URL + "/" + customerId))
                    .header("Content-Type", "application/json")
                    .PUT(HttpRequest.BodyPublishers.ofString(requestBody))
                    .build();

            sendRequestAndRefresh(request, "KYC updated successfully!");
        } catch (Exception e) {
            showAlert(Alert.AlertType.ERROR, "Error", "Failed to update KYC: " + e.getMessage());
        }
    }

    @FXML
    private void handleDelete() {
        CustomerKyc selectedKyc = kycTable.getSelectionModel().getSelectedItem();
        if (selectedKyc == null) {
            showAlert(Alert.AlertType.WARNING, "Selection Required", "Please select a KYC record from the table to delete.");
            return;
        }

        Alert confirmation = new Alert(Alert.AlertType.CONFIRMATION, "Are you sure you want to delete the KYC for customer " + selectedKyc.customerIdProperty().get() + "?", ButtonType.YES, ButtonType.NO);
        Optional<ButtonType> result = confirmation.showAndWait();

        if (result.isPresent() && result.get() == ButtonType.YES) {
            long customerId = selectedKyc.customerIdProperty().get();
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(API_BASE_URL + "/" + customerId))
                    .DELETE()
                    .build();
            sendRequestAndRefresh(request, "KYC deleted successfully!");
        }
    }

    private void sendRequestAndRefresh(HttpRequest request, String successMessage) {
        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenAccept(response -> {
                    if (response.statusCode() >= 200 && response.statusCode() < 300) {
                        Platform.runLater(() -> {
                            showAlert(Alert.AlertType.INFORMATION, "Success", successMessage);
                            loadAllKycData();
                        });
                    } else {
                        Platform.runLater(() -> showAlert(Alert.AlertType.ERROR, "Request Failed", "Server responded with status " + response.statusCode() + ":\n" + response.body()));
                    }
                });
    }

    // --- Helper Methods ---

    private CustomerKycDTO createDtoFromForm() {
        if (panField.getText().isEmpty() || aadhaarField.getText().isEmpty()) {
            showAlert(Alert.AlertType.WARNING, "Validation Error", "PAN and Aadhaar numbers are required.");
            return null;
        }
        CustomerKycDTO dto = new CustomerKycDTO();
        dto.setPanNumber(panField.getText());
        dto.setAadhaarNumber(aadhaarField.getText());
        dto.setPhotoPath(photoPathField.getText());
        dto.setVerifiedBy(verifiedByField.getText());
        dto.setRemarks(remarksField.getText());
        return dto;
    }

    private void populateForm(CustomerKyc kyc) {
        customerIdField.setText(String.valueOf(kyc.customerIdProperty().get()));
        panField.setText(kyc.panNumberProperty().get());
        aadhaarField.setText(kyc.aadhaarNumberProperty().get());
        photoPathField.setText(kyc.photoPathProperty().get());
        verifiedByField.setText(kyc.verifiedByProperty().get());
        verifiedOnField.setText(kyc.verifiedOnProperty().get());
        remarksField.setText(kyc.remarksProperty().get());
        // Prevent editing of key identifiers
        customerIdField.setEditable(false);
        verifiedOnField.setEditable(false);
    }

    private void clearForm() {
        kycTable.getSelectionModel().clearSelection();
        customerIdField.clear();
        panField.clear();
        aadhaarField.clear();
        photoPathField.clear();
        verifiedByField.clear();
        verifiedOnField.clear();
        remarksField.clear();
        customerIdField.setEditable(true);
    }

    private void showAlert(Alert.AlertType type, String title, String message) {
        Alert alert = new Alert(type);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }
}