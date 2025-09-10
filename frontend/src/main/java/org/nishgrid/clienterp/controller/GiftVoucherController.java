package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import org.nishgrid.clienterp.dto.GiftVoucherCreateDTO;
import org.nishgrid.clienterp.model.GiftVoucher;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

public class GiftVoucherController {

    @FXML private TextField voucherCodeField, customerIdField, valueField;
    @FXML private ComboBox<String> statusBox;
    @FXML private TableView<GiftVoucher> voucherTable;
    @FXML private TableColumn<GiftVoucher, String> voucherCodeCol;
    @FXML private TableColumn<GiftVoucher, Integer> customerIdCol;
    @FXML private TableColumn<GiftVoucher, Number> valueCol;
    @FXML private TableColumn<GiftVoucher, String> statusCol;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper();
    private final String API_BASE_URL = "http://localhost:8080/api/vouchers";

    @FXML
    public void initialize() {
        statusBox.setItems(FXCollections.observableArrayList("Used", "Unused"));
        voucherCodeField.setEditable(false);
        voucherCodeField.setPromptText("Auto-generated");

        voucherCodeCol.setCellValueFactory(data -> data.getValue().voucherCodeProperty());
        customerIdCol.setCellValueFactory(data -> data.getValue().customerIdProperty().asObject());
        valueCol.setCellValueFactory(data -> data.getValue().valueProperty());
        statusCol.setCellValueFactory(data -> data.getValue().usedStatusProperty());

        voucherTable.getSelectionModel().selectedItemProperty().addListener(
                (obs, oldSelection, newSelection) -> {
                    if (newSelection != null) {
                        populateForm(newSelection);
                    }
                });

        loadVouchers();
    }

    private void loadVouchers() {
        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(API_BASE_URL)).GET().build();
        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenApply(HttpResponse::body)
                .thenAccept(body -> {
                    try {
                        List<GiftVoucherCreateDTO> dtoList = objectMapper.readValue(body, new TypeReference<>() {});
                        List<GiftVoucher> fxList = dtoList.stream()
                                .map(dto -> new GiftVoucher(
                                        dto.getId(),
                                        dto.getVoucherCode(),
                                        dto.getCustomerId().intValue(),
                                        dto.getValue(),
                                        dto.getUsedStatus()))
                                .collect(Collectors.toList());
                        Platform.runLater(() -> {
                            voucherTable.setItems(FXCollections.observableArrayList(fxList));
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
            GiftVoucherCreateDTO createDto = new GiftVoucherCreateDTO();
            createDto.setCustomerId(Long.parseLong(customerIdField.getText()));
            createDto.setValue(Double.parseDouble(valueField.getText()));

            String requestBody = objectMapper.writeValueAsString(createDto);
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(API_BASE_URL))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(requestBody))
                    .build();
            sendRequestAndRefresh(request, "Voucher added successfully!");
        } catch (Exception e) {
            showAlert("Error", "Failed to add voucher: " + e.getMessage());
        }
    }

    @FXML
    private void handleEdit() {
        GiftVoucher selected = voucherTable.getSelectionModel().getSelectedItem();
        if (selected == null) {
            showAlert("Warning", "Please select a voucher to update.");
            return;
        }
        try {
            String newStatus = statusBox.getValue();
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(API_BASE_URL + "/" + selected.getId() + "/status"))
                    .header("Content-Type", "text/plain")
                    .PUT(HttpRequest.BodyPublishers.ofString(newStatus))
                    .build();
            sendRequestAndRefresh(request, "Voucher status updated!");
        } catch (Exception e) {
            showAlert("Error", "Failed to update voucher: " + e.getMessage());
        }
    }

    @FXML
    private void handleDelete() {
        GiftVoucher selected = voucherTable.getSelectionModel().getSelectedItem();
        if (selected == null) {
            showAlert("Warning", "Please select a voucher to delete.");
            return;
        }

        Alert confirmation = new Alert(Alert.AlertType.CONFIRMATION, "Delete voucher " + selected.getVoucherCode() + "?", ButtonType.YES, ButtonType.NO);
        Optional<ButtonType> result = confirmation.showAndWait();

        if (result.isPresent() && result.get() == ButtonType.YES) {
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(API_BASE_URL + "/" + selected.getId()))
                    .DELETE()
                    .build();
            sendRequestAndRefresh(request, "Voucher deleted successfully!");
        }
    }

    private void sendRequestAndRefresh(HttpRequest request, String successMessage) {
        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenAccept(response -> {
                    if (response.statusCode() >= 200 && response.statusCode() < 300) {
                        Platform.runLater(() -> {
                            showAlert("Success", successMessage);
                            loadVouchers();
                        });
                    } else {
                        Platform.runLater(() -> showAlert("Request Failed", "Server responded with status " + response.statusCode() + ":\n" + response.body()));
                    }
                });
    }

    private void populateForm(GiftVoucher voucher) {
        voucherCodeField.setText(voucher.getVoucherCode());
        customerIdField.setText(String.valueOf(voucher.customerIdProperty().get()));
        valueField.setText(String.valueOf(voucher.valueProperty().get()));
        statusBox.setValue(voucher.usedStatusProperty().get());
    }

    private void clearForm() {
        voucherTable.getSelectionModel().clearSelection();
        voucherCodeField.clear();
        customerIdField.clear();
        valueField.clear();
        statusBox.setValue(null);
    }

    private void showAlert(String title, String msg) {
        Alert.AlertType type = title.equals("Success") ? Alert.AlertType.INFORMATION : Alert.AlertType.WARNING;
        if(title.equals("Error")) type = Alert.AlertType.ERROR;

        Alert alert = new Alert(type, msg);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.showAndWait();
    }
}