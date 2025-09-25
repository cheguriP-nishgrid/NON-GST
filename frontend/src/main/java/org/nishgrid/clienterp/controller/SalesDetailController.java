package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.stage.Stage;
import org.nishgrid.clienterp.dto.SalesInvoiceDto;
import org.nishgrid.clienterp.dto.SalesItemDto;
import org.nishgrid.clienterp.service.ApiService;

import java.io.IOException;
import java.math.BigDecimal;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.text.NumberFormat;
import java.util.Locale;

public class SalesDetailController {

    @FXML private Label invoiceNoLabel, invoiceDateLabel, customerNameLabel, customerMobileLabel, netAmountLabel;
    @FXML private TableView<SalesItemDto> itemsTable;
    @FXML private TableColumn<SalesItemDto, String> itemNameCol;
    @FXML private TableColumn<SalesItemDto, Double> netWeightCol;
    @FXML private TableColumn<SalesItemDto, BigDecimal> totalPriceCol;

    private final HttpClient httpClient = HttpClient.newHttpClient();
    private final ObjectMapper objectMapper = new ObjectMapper().registerModule(new JavaTimeModule());

    public void loadInvoiceData(Long invoiceId) {
        String url = ApiService.getBaseUrl() + "/sales/" + invoiceId;
        HttpRequest request = HttpRequest.newBuilder().uri(URI.create(url)).GET().build();

        httpClient.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenAccept(response -> {
                    if (response.statusCode() == 200) {
                        try {
                            SalesInvoiceDto invoice = objectMapper.readValue(response.body(), SalesInvoiceDto.class);
                            Platform.runLater(() -> populateView(invoice));
                        } catch (IOException e) {
                            e.printStackTrace();
                        }
                    }
                });
    }

    private void populateView(SalesInvoiceDto invoice) {
        invoiceNoLabel.setText(invoice.getInvoiceNo());
        invoiceDateLabel.setText(invoice.getInvoiceDate().toString());
        customerNameLabel.setText(invoice.getCustomer().getName());
        customerMobileLabel.setText(invoice.getCustomer().getMobile());

        // Indian currency formatting
        NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(new Locale("en", "IN"));
        netAmountLabel.setText(currencyFormat.format(invoice.getNetAmount()));

        itemNameCol.setCellValueFactory(new PropertyValueFactory<>("itemName"));
        netWeightCol.setCellValueFactory(new PropertyValueFactory<>("netWeight"));
        totalPriceCol.setCellValueFactory(new PropertyValueFactory<>("totalPrice"));
        totalPriceCol.setCellFactory(tc -> new TableCell<>() {
            @Override
            protected void updateItem(BigDecimal item, boolean empty) {
                super.updateItem(item, empty);
                setText(empty || item == null ? null : currencyFormat.format(item));
            }
        });

        itemsTable.setItems(FXCollections.observableArrayList(invoice.getSalesItems()));
    }

    @FXML
    private void handleClose() {
        Stage stage = (Stage) invoiceNoLabel.getScene().getWindow();
        stage.close();
    }
}
