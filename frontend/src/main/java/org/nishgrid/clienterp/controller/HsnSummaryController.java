package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import org.nishgrid.clienterp.dto.HsnSummaryDTO; // Client-side DTO
import org.nishgrid.clienterp.model.HsnSummary;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.util.List;
import java.util.stream.Collectors;

public class HsnSummaryController {

    @FXML private TableView<HsnSummary> hsnTable;
    @FXML private TableColumn<HsnSummary, String> hsnCodeCol;
    @FXML private TableColumn<HsnSummary, Number> totalQtyCol;
    @FXML private TableColumn<HsnSummary, Number> taxableValueCol;
    @FXML private TableColumn<HsnSummary, Number> gstAmountCol;
    @FXML private TableColumn<HsnSummary, String> monthCol;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper();
    private final String API_URL = "http://localhost:8080/api/hsn-summary";

    @FXML
    public void initialize() {
        hsnCodeCol.setCellValueFactory(data -> data.getValue().hsnCodeProperty());
        totalQtyCol.setCellValueFactory(data -> data.getValue().totalQtyProperty());
        taxableValueCol.setCellValueFactory(data -> data.getValue().taxableValueProperty());
        gstAmountCol.setCellValueFactory(data -> data.getValue().gstAmountProperty());
        monthCol.setCellValueFactory(data -> data.getValue().monthProperty());

        loadSummaries();
    }

    private void loadSummaries() {
        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(API_URL)).GET().build();
        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenApply(HttpResponse::body)
                .thenAccept(body -> {
                    try {
                        // You'll need a client-side HsnSummaryDTO
                        List<HsnSummaryDTO> dtoList = objectMapper.readValue(body, new TypeReference<>() {});
                        List<HsnSummary> fxList = dtoList.stream()
                                .map(dto -> new HsnSummary(
                                        dto.getHsnCode(), dto.getTotalQty(),
                                        dto.getTaxableValue(), dto.getGstAmount(), dto.getMonth()
                                ))
                                .collect(Collectors.toList());
                        Platform.runLater(() -> hsnTable.setItems(FXCollections.observableArrayList(fxList)));
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                });
    }
}