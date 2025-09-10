package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.control.Alert.AlertType;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.scene.control.cell.TextFieldTableCell;
import javafx.util.converter.DoubleStringConverter;
import org.nishgrid.clienterp.dto.SaleRequestDTO;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class RegistrationController {

    // --- Customer Fields ---
    @FXML private TextField customerIdField;
    @FXML private TextField customerNameField;
    @FXML private TextField customerMobileField;
    @FXML private TextField customerEmailField;
    @FXML private TextArea customerAddressField;
    @FXML private TextField customerGstinField;
    @FXML private DatePicker customerCreatedAtPicker;

    // --- Invoice Fields ---
    @FXML private TextField invoiceIdField;
    @FXML private TextField invoiceNoField;
    @FXML private DatePicker invoiceDatePicker;
    @FXML private ComboBox<String> salesTypeBox;
    @FXML private ComboBox<String> paymentModeBox;
    @FXML private TextField totalAmountField;
    @FXML private TextField discountField;
    @FXML private TextField gstPercentField;
    @FXML private TextField gstAmountField;
    @FXML private TextField cgstField;
    @FXML private TextField sgstField;
    @FXML private TextField netAmountField;
    @FXML private ComboBox<String> statusBox;
    @FXML private TextArea remarksField;
    @FXML private TextField createdByField;
    @FXML private DatePicker createdAtPicker;

    // --- Sales Item Input Fields (right side form) ---
    @FXML private TextField itemNameField;
    @FXML private TextField hsnCodeField;
    @FXML private TextField purityField;
    @FXML private TextField grossWeightField;
    @FXML private TextField netWeightField;
    @FXML private TextField wastagePercentField;
    @FXML private TextField ratePerGramField;
    @FXML private TextField makingChargeField;
    @FXML private TextField totalPriceField;
    @FXML private TextField taxAmountField;

    // --- Sales Item TableView and Columns ---
    @FXML private TableView<SaleRequestDTO.SalesItemDTO> salesItemTableView;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, String> itemNameColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, String> hsnCodeColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, String> purityColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> grossWeightColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> netWeightColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> wastagePercentColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> ratePerGramColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> makingChargeColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> totalPriceColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> taxAmountColumn;

    // --- Data list for the TableView ---
    private final ObservableList<SaleRequestDTO.SalesItemDTO> salesItemsData = FXCollections.observableArrayList();

    // --- Payment Fields ---
    @FXML private TextField paymentIdField;
    @FXML private TextField paymentInvoiceIdField;
    @FXML private DatePicker paymentDatePicker;
    @FXML private TextField paymentAmountField;
    @FXML private ComboBox<String> paymentModeBoxPayment;
    @FXML private TextField referenceNoField;
    @FXML private TextField receivedByField;


    @FXML
    private void initialize() {
        setupSalesItemTable();
    }

    private void setupSalesItemTable() {
        // 1. Link table columns to the DTO properties
        itemNameColumn.setCellValueFactory(new PropertyValueFactory<>("itemName"));
        hsnCodeColumn.setCellValueFactory(new PropertyValueFactory<>("hsnCode"));
        purityColumn.setCellValueFactory(new PropertyValueFactory<>("purity"));
        grossWeightColumn.setCellValueFactory(new PropertyValueFactory<>("grossWeight"));
        netWeightColumn.setCellValueFactory(new PropertyValueFactory<>("netWeight"));
        wastagePercentColumn.setCellValueFactory(new PropertyValueFactory<>("wastagePercent"));
        ratePerGramColumn.setCellValueFactory(new PropertyValueFactory<>("ratePerGram"));
        makingChargeColumn.setCellValueFactory(new PropertyValueFactory<>("makingCharge"));
        totalPriceColumn.setCellValueFactory(new PropertyValueFactory<>("totalPrice"));
        taxAmountColumn.setCellValueFactory(new PropertyValueFactory<>("taxAmount"));

        // 2. Make columns editable with TextField cells
        makeColumnEditable(itemNameColumn, null); // For String, converter is not needed
        makeColumnEditable(hsnCodeColumn, null);
        makeColumnEditable(purityColumn, null);
        makeColumnEditable(grossWeightColumn, new DoubleStringConverter());
        makeColumnEditable(netWeightColumn, new DoubleStringConverter());
        makeColumnEditable(wastagePercentColumn, new DoubleStringConverter());
        makeColumnEditable(ratePerGramColumn, new DoubleStringConverter());
        makeColumnEditable(makingChargeColumn, new DoubleStringConverter());
        makeColumnEditable(totalPriceColumn, new DoubleStringConverter());
        makeColumnEditable(taxAmountColumn, new DoubleStringConverter());

        // 3. Set the items from our data list and define commit handlers
        salesItemTableView.setItems(salesItemsData);
        setEditCommitHandlers();
    }

    // Generic helper to reduce boilerplate for making columns editable
    private <T> void makeColumnEditable(TableColumn<SaleRequestDTO.SalesItemDTO, T> column, javafx.util.StringConverter<T> converter) {
        column.setCellFactory(TextFieldTableCell.forTableColumn(converter));
    }

    // Set handlers to update the DTO when a cell is edited
    private void setEditCommitHandlers() {
        itemNameColumn.setOnEditCommit(event -> event.getRowValue().setItemName(event.getNewValue()));
        hsnCodeColumn.setOnEditCommit(event -> event.getRowValue().setHsnCode(event.getNewValue()));
        purityColumn.setOnEditCommit(event -> event.getRowValue().setPurity(event.getNewValue()));
        grossWeightColumn.setOnEditCommit(event -> event.getRowValue().setGrossWeight(event.getNewValue()));
        netWeightColumn.setOnEditCommit(event -> event.getRowValue().setNetWeight(event.getNewValue()));
        wastagePercentColumn.setOnEditCommit(event -> event.getRowValue().setWastagePercent(event.getNewValue()));
        ratePerGramColumn.setOnEditCommit(event -> event.getRowValue().setRatePerGram(event.getNewValue()));
        makingChargeColumn.setOnEditCommit(event -> event.getRowValue().setMakingCharge(event.getNewValue()));
        totalPriceColumn.setOnEditCommit(event -> event.getRowValue().setTotalPrice(event.getNewValue()));
        taxAmountColumn.setOnEditCommit(event -> event.getRowValue().setTaxAmount(event.getNewValue()));
    }

    @FXML
    private void handleAddItem() {
        SaleRequestDTO.SalesItemDTO item = new SaleRequestDTO.SalesItemDTO();
        item.setItemName(itemNameField.getText());
        item.setHsnCode(hsnCodeField.getText());
        item.setPurity(purityField.getText());
        item.setGrossWeight(parseDoubleSafe(grossWeightField.getText()));
        item.setNetWeight(parseDoubleSafe(netWeightField.getText()));
        item.setWastagePercent(parseDoubleSafe(wastagePercentField.getText()));
        item.setRatePerGram(parseDoubleSafe(ratePerGramField.getText()));
        item.setMakingCharge(parseDoubleSafe(makingChargeField.getText()));
        item.setTotalPrice(parseDoubleSafe(totalPriceField.getText()));
        item.setTaxAmount(parseDoubleSafe(taxAmountField.getText()));

        salesItemsData.add(item);
        clearSalesItemInputs();
    }

    @FXML
    private void handleDeleteItem() {
        SaleRequestDTO.SalesItemDTO selectedItem = salesItemTableView.getSelectionModel().getSelectedItem();
        if (selectedItem != null) {
            salesItemsData.remove(selectedItem);
        } else {
            showAlert(AlertType.WARNING, "No Selection", "Please select an item in the table to delete.");
        }
    }

    @FXML
    private void handleSubmit() {
        if (salesItemsData.isEmpty()) {
            showAlert(AlertType.WARNING, "Validation Error", "Please add at least one sales item to the invoice.");
            return;
        }

        try {
            SaleRequestDTO saleRequest = new SaleRequestDTO();

            // Populate Customer Info
            saleRequest.setCustomerId(parseLongSafe(customerIdField.getText()));
            saleRequest.setCustomerName(customerNameField.getText());
            saleRequest.setCustomerMobile(customerMobileField.getText());
            saleRequest.setCustomerEmail(customerEmailField.getText());
            saleRequest.setCustomerAddress(customerAddressField.getText());
            saleRequest.setCustomerGstin(customerGstinField.getText());
            saleRequest.setCustomerCreatedAt(customerCreatedAtPicker.getValue());

            // Populate Invoice Info
            saleRequest.setInvoiceId(parseLongSafe(invoiceIdField.getText()));
            saleRequest.setInvoiceNo(invoiceNoField.getText());
            saleRequest.setInvoiceDate(invoiceDatePicker.getValue());
            saleRequest.setSalesType(salesTypeBox.getValue());
            saleRequest.setPaymentMode(paymentModeBox.getValue());
            saleRequest.setTotalAmount(parseDoubleSafe(totalAmountField.getText()));
            saleRequest.setDiscount(parseDoubleSafe(discountField.getText()));
            saleRequest.setGstPercent(parseDoubleSafe(gstPercentField.getText()));
            saleRequest.setGstAmount(parseDoubleSafe(gstAmountField.getText()));
            saleRequest.setCgst(parseDoubleSafe(cgstField.getText()));
            saleRequest.setSgst(parseDoubleSafe(sgstField.getText()));
            saleRequest.setNetAmount(parseDoubleSafe(netAmountField.getText()));
            saleRequest.setStatus(statusBox.getValue());
            saleRequest.setRemarks(remarksField.getText());
            saleRequest.setCreatedBy(createdByField.getText());
            saleRequest.setCreatedAt(createdAtPicker.getValue());

            // Set the list of items from our table data
            saleRequest.setItems(new ArrayList<>(salesItemsData));

            // Populate Payment Info
            SaleRequestDTO.PaymentDTO payment = new SaleRequestDTO.PaymentDTO();
            payment.setPaymentDate(paymentDatePicker.getValue());
            payment.setAmount(parseDoubleSafe(paymentAmountField.getText()));
            payment.setMode(paymentModeBoxPayment.getValue());
            payment.setReferenceNo(referenceNoField.getText());
            payment.setReceivedBy(receivedByField.getText());
            List<SaleRequestDTO.PaymentDTO> payments = new ArrayList<>();
            payments.add(payment);
            saleRequest.setPayments(payments);

            // Send Request to Backend
            ObjectMapper mapper = new ObjectMapper();
            mapper.registerModule(new JavaTimeModule());
            String json = mapper.writeValueAsString(saleRequest);

            HttpClient client = HttpClient.newHttpClient();
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create("http://localhost:8080/api/sales"))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(json))
                    .build();

            HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());

            if (response.statusCode() >= 200 && response.statusCode() < 300) {
                showAlert(AlertType.INFORMATION, "Success", "Sale saved successfully!");
                resetForm();
            } else {
                showAlert(AlertType.ERROR, "Submission Failed", "Server responded with status: " + response.statusCode() + "\n" + response.body());
            }

        } catch (Exception e) {
            e.printStackTrace();
            showAlert(AlertType.ERROR, "Error", "Failed to save sale: " + e.getMessage());
        }
    }

    private void resetForm() {
        // Reset customer fields
        customerIdField.clear();
        customerNameField.clear();
        customerMobileField.clear();
        customerEmailField.clear();
        customerAddressField.clear();
        customerGstinField.clear();
        customerCreatedAtPicker.setValue(null);

        // Reset invoice fields
        invoiceIdField.clear();
        invoiceNoField.clear();
        invoiceDatePicker.setValue(null);
        salesTypeBox.getSelectionModel().clearSelection();
        paymentModeBox.getSelectionModel().clearSelection();
        totalAmountField.clear();
        discountField.clear();
        gstPercentField.clear();
        gstAmountField.clear();
        cgstField.clear();
        sgstField.clear();
        netAmountField.clear();
        statusBox.getSelectionModel().clearSelection();
        remarksField.clear();
        createdByField.clear();
        createdAtPicker.setValue(null);

        // Clear the sales item input fields AND the table data
        clearSalesItemInputs();
        salesItemsData.clear();

        // Reset payment fields
        paymentIdField.clear();
        paymentInvoiceIdField.clear();
        paymentDatePicker.setValue(null);
        paymentAmountField.clear();
        paymentModeBoxPayment.getSelectionModel().clearSelection();
        referenceNoField.clear();
        receivedByField.clear();
    }

    private void clearSalesItemInputs() {
        itemNameField.clear();
        hsnCodeField.clear();
        purityField.clear();
        grossWeightField.clear();
        netWeightField.clear();
        wastagePercentField.clear();
        ratePerGramField.clear();
        makingChargeField.clear();
        totalPriceField.clear();
        taxAmountField.clear();
    }

    private Long parseLongSafe(String text) {
        try {
            return (text == null || text.isBlank()) ? null : Long.parseLong(text.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private Double parseDoubleSafe(String text) {
        try {
            return (text == null || text.isBlank()) ? 0.0 : Double.parseDouble(text.trim());
        } catch (NumberFormatException e) {
            return 0.0;
        }
    }

    private void showAlert(AlertType alertType, String title, String content) {
        Alert alert = new Alert(alertType);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(content);
        alert.showAndWait();
    }
}