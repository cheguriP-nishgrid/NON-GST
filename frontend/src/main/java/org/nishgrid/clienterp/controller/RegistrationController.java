package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.collections.ListChangeListener;
import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.control.Alert.AlertType;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.scene.layout.Priority;
import javafx.scene.layout.VBox;
import javafx.util.StringConverter;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.nishgrid.clienterp.dto.SaleRequestDTO;
import org.nishgrid.clienterp.service.ApiService;

import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.ArrayList;
import java.util.Map;
import java.util.function.UnaryOperator;
import java.util.regex.Pattern;

public class RegistrationController {

    // --- FXML Fields ---
    @FXML private TextField customerNameField;
    @FXML private TextField customerMobileField;
    @FXML private TextField customerEmailField;
    @FXML private TextArea customerAddressField;
    @FXML private TextField customerGstinField;
    @FXML private TextField invoiceNoField;
    @FXML private DatePicker invoiceDatePicker;
    @FXML private ComboBox<String> paymentModeBox;
    @FXML private TextField otherPaymentModeField;
    @FXML private TextField totalAmountField;
    @FXML private TextField discountField;
    @FXML private TextField gstPercentField;
    @FXML private TextField gstAmountField;
    @FXML private TextField netAmountField;
    @FXML private TextArea remarksField;
    @FXML private TextField itemNameField;
    @FXML private TextField hsnCodeField;
    @FXML private TextField purityField;
    @FXML private TextField grossWeightField;
    @FXML private TextField netWeightField;
    @FXML private TextField ratePerGramField;
    @FXML private TextField makingChargeField;
    @FXML private TextField totalPriceField;
    @FXML private TableView<SaleRequestDTO.SalesItemDTO> salesItemTableView;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, String> itemNameColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, String> hsnCodeColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, String> purityColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> grossWeightColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> netWeightColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> ratePerGramColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> makingChargeColumn;
    @FXML private TableColumn<SaleRequestDTO.SalesItemDTO, Double> totalPriceColumn;

    private final ObservableList<SaleRequestDTO.SalesItemDTO> salesItemsData = FXCollections.observableArrayList();
    private final ObjectMapper mapper = new ObjectMapper().registerModule(new JavaTimeModule());
    private final HttpClient client = HttpClient.newHttpClient();
    private final Pattern EMAIL_PATTERN = Pattern.compile(
            "^[A-Z0-9._%+-]+@[A-Z0-9.-]+\\.[A-Z]{2,6}$",
            Pattern.CASE_INSENSITIVE
    );
    private final DateTimeFormatter dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");

    // Track the currently selected item for editing
    private SaleRequestDTO.SalesItemDTO selectedItem = null;

    @Data
    @NoArgsConstructor
    private static class ErrorResponseDTO { private String message; }

    @FXML
    private void initialize() {
        setupSalesItemTable();
        addCalculationListeners();
        addPaymentModeListener();
        setupValidation();
        fetchAndSetNextInvoiceNumber();
        invoiceDatePicker.setValue(LocalDate.now());

        // Populate fields on row selection
        salesItemTableView.getSelectionModel().selectedItemProperty().addListener((obs, oldSelection, newSelection) -> {
            if (newSelection != null) {
                selectedItem = newSelection;
                populateItemFields(selectedItem);
            } else {
                selectedItem = null;
                clearSalesItemInputs();
            }
        });
    }

    // ------------------- VALIDATION -------------------

    private void setupValidation() {
        // Mobile number - max 10 digits
        UnaryOperator<TextFormatter.Change> tenDigitFilter = change -> {
            String newText = change.getControlNewText();
            return newText.matches("\\d{0,10}") ? change : null;
        };
        customerMobileField.setTextFormatter(new TextFormatter<>(tenDigitFilter));

        // Auto-clear red border once valid
        customerNameField.textProperty().addListener((obs, oldV, newV) -> {
            if (!newV.isBlank()) clearHighlight(customerNameField);
        });
        customerMobileField.textProperty().addListener((obs, oldV, newV) -> {
            if (newV != null && newV.length() == 10) clearHighlight(customerMobileField);
        });
        customerEmailField.textProperty().addListener((obs, oldV, newV) -> {
            if (newV.isBlank() || EMAIL_PATTERN.matcher(newV).matches()) clearHighlight(customerEmailField);
        });
        invoiceDatePicker.valueProperty().addListener((obs, oldV, newV) -> {
            if (newV != null) clearHighlight(invoiceDatePicker.getEditor());
        });
        paymentModeBox.valueProperty().addListener((obs, oldV, newV) -> {
            if (newV != null && !newV.isBlank()) clearHighlight(paymentModeBox);
        });
        otherPaymentModeField.textProperty().addListener((obs, oldV, newV) -> {
            if (!newV.isBlank()) clearHighlight(otherPaymentModeField);
        });

        // Date picker: disable future dates
        invoiceDatePicker.setDayCellFactory(picker -> new DateCell() {
            @Override
            public void updateItem(LocalDate date, boolean empty) {
                super.updateItem(date, empty);
                setDisable(empty || date.isAfter(LocalDate.now()));
            }
        });

        invoiceDatePicker.setConverter(new StringConverter<>() {
            @Override
            public String toString(LocalDate date) {
                return (date != null) ? dateFormatter.format(date) : "";
            }
            @Override
            public LocalDate fromString(String string) {
                if (string != null && !string.isEmpty()) {
                    try { return LocalDate.parse(string, dateFormatter); }
                    catch (DateTimeParseException e) { return null; }
                }
                return null;
            }
        });
    }

    private boolean validateInputs() {
        clearFieldHighlights();

        if (customerNameField.getText().isBlank()) {
            showErrorAlert("Customer name is required.");
            highlightField(customerNameField);
            return false;
        }
        if (customerMobileField.getText().length() != 10) {
            showErrorAlert("Mobile number must be 10 digits.");
            highlightField(customerMobileField);
            return false;
        }
        if (!customerEmailField.getText().isBlank() && !EMAIL_PATTERN.matcher(customerEmailField.getText()).matches()) {
            showErrorAlert("Invalid email format. Example: abc@gmail.com");
            highlightField(customerEmailField);
            return false;
        }
        if (invoiceDatePicker.getValue() == null) {
            showErrorAlert("Invoice date is required.");
            highlightField(invoiceDatePicker.getEditor());
            return false;
        }
        if (paymentModeBox.getValue() == null || paymentModeBox.getValue().isBlank()) {
            showErrorAlert("Select a payment mode.");
            highlightField(paymentModeBox);
            return false;
        }
        if ("Other".equals(paymentModeBox.getValue()) && otherPaymentModeField.getText().isBlank()) {
            showErrorAlert("Specify other payment mode.");
            highlightField(otherPaymentModeField);
            return false;
        }
        if (salesItemsData.isEmpty()) {
            showErrorAlert("Add at least one item.");
            return false;
        }

        return true;
    }

    private void highlightField(Control field) {
        field.setStyle("-fx-border-color: red; -fx-border-width: 2;");
    }

    private void clearHighlight(Control field) {
        field.setStyle("");
    }

    private void clearFieldHighlights() {
        Control[] controls = {
                customerNameField, customerMobileField, customerEmailField,
                invoiceDatePicker.getEditor(), paymentModeBox, otherPaymentModeField,
                itemNameField, totalPriceField
        };
        for (Control c : controls) clearHighlight(c);
    }

    // ------------------- ITEM TABLE + CALCULATIONS -------------------

    private void setupSalesItemTable() {
        itemNameColumn.setCellValueFactory(new PropertyValueFactory<>("itemName"));
        hsnCodeColumn.setCellValueFactory(new PropertyValueFactory<>("hsnCode"));
        purityColumn.setCellValueFactory(new PropertyValueFactory<>("purity"));
        grossWeightColumn.setCellValueFactory(new PropertyValueFactory<>("grossWeight"));
        netWeightColumn.setCellValueFactory(new PropertyValueFactory<>("netWeight"));
        ratePerGramColumn.setCellValueFactory(new PropertyValueFactory<>("ratePerGram"));
        makingChargeColumn.setCellValueFactory(new PropertyValueFactory<>("makingCharge"));
        totalPriceColumn.setCellValueFactory(new PropertyValueFactory<>("totalPrice"));

        salesItemTableView.setItems(salesItemsData);
        VBox.setVgrow(salesItemTableView, Priority.ALWAYS);
    }

    private void addCalculationListeners() {
        netWeightField.textProperty().addListener((obs, oldV, newV) -> updateItemTotalPrice());
        ratePerGramField.textProperty().addListener((obs, oldV, newV) -> updateItemTotalPrice());
        makingChargeField.textProperty().addListener((obs, oldV, newV) -> updateItemTotalPrice());
        discountField.textProperty().addListener((obs, oldV, newV) -> updateInvoiceTotals());
        gstPercentField.textProperty().addListener((obs, oldV, newV) -> updateInvoiceTotals());
        salesItemsData.addListener((ListChangeListener<SaleRequestDTO.SalesItemDTO>) c -> updateInvoiceTotals());
    }

    private void addPaymentModeListener() {
        paymentModeBox.getSelectionModel().selectedItemProperty().addListener((options, oldValue, newValue) -> {
            boolean isOther = "Other".equals(newValue);
            otherPaymentModeField.setVisible(isOther);
            otherPaymentModeField.setManaged(isOther);
            if (!isOther) otherPaymentModeField.clear();
        });
    }

    private void updateItemTotalPrice() {
        double netWeight = parseDoubleSafe(netWeightField.getText());
        double rate = parseDoubleSafe(ratePerGramField.getText());
        double makingPercent = parseDoubleSafe(makingChargeField.getText());
        double total = netWeight * rate + ((netWeight * rate) * makingPercent / 100);
        totalPriceField.setText(String.format("%.2f", total));
    }

    private void updateInvoiceTotals() {
        double total = salesItemsData.stream().mapToDouble(SaleRequestDTO.SalesItemDTO::getTotalPrice).sum();
        totalAmountField.setText(String.format("%.2f", total));

        double discountPercent = parseDoubleSafe(discountField.getText());
        double discountAmount = total * discountPercent / 100;
        double gstPercent = parseDoubleSafe(gstPercentField.getText());
        double gstAmount = (total - discountAmount) * gstPercent / 100;

        gstAmountField.setText(String.format("%.2f", gstAmount));
        netAmountField.setText(String.format("%.2f", total - discountAmount + gstAmount));
    }

    // ------------------- ITEM CRUD -------------------

    @FXML
    private void handleAddItem() {
        if (itemNameField.getText().isBlank()) {
            showErrorAlert("Item Name is required.");
            highlightField(itemNameField);
            return;
        }
        if (parseDoubleSafe(totalPriceField.getText()) <= 0) {
            showErrorAlert("Total price must be greater than 0.");
            highlightField(totalPriceField);
            return;
        }

        if (selectedItem != null) {
            // Update existing
            selectedItem.setItemName(itemNameField.getText());
            selectedItem.setHsnCode(hsnCodeField.getText());
            selectedItem.setPurity(purityField.getText());
            selectedItem.setGrossWeight(parseDoubleSafe(grossWeightField.getText()));
            selectedItem.setNetWeight(parseDoubleSafe(netWeightField.getText()));
            selectedItem.setRatePerGram(parseDoubleSafe(ratePerGramField.getText()));
            selectedItem.setMakingCharge(parseDoubleSafe(makingChargeField.getText()));
            selectedItem.setTotalPrice(parseDoubleSafe(totalPriceField.getText()));
            salesItemTableView.refresh();
            selectedItem = null;
        } else {
            SaleRequestDTO.SalesItemDTO item = new SaleRequestDTO.SalesItemDTO();
            item.setItemName(itemNameField.getText());
            item.setHsnCode(hsnCodeField.getText());
            item.setPurity(purityField.getText());
            item.setGrossWeight(parseDoubleSafe(grossWeightField.getText()));
            item.setNetWeight(parseDoubleSafe(netWeightField.getText()));
            item.setRatePerGram(parseDoubleSafe(ratePerGramField.getText()));
            item.setMakingCharge(parseDoubleSafe(makingChargeField.getText()));
            item.setTotalPrice(parseDoubleSafe(totalPriceField.getText()));
            salesItemsData.add(item);
        }

        clearSalesItemInputs();
        updateInvoiceTotals();
    }

    private void populateItemFields(SaleRequestDTO.SalesItemDTO item) {
        itemNameField.setText(item.getItemName());
        hsnCodeField.setText(item.getHsnCode());
        purityField.setText(item.getPurity());
        grossWeightField.setText(String.valueOf(item.getGrossWeight()));
        netWeightField.setText(String.valueOf(item.getNetWeight()));
        ratePerGramField.setText(String.valueOf(item.getRatePerGram()));
        makingChargeField.setText(String.valueOf(item.getMakingCharge()));
        totalPriceField.setText(String.valueOf(item.getTotalPrice()));
    }

    @FXML
    private void handleEditSelectedItem() {
        SaleRequestDTO.SalesItemDTO selected = salesItemTableView.getSelectionModel().getSelectedItem();
        if (selected == null) {
            showAlert(Alert.AlertType.WARNING, "No Selection", "Select an item to edit.");
            return;
        }
        populateItemFields(selected);
        salesItemsData.remove(selected); // remove so it can be re-added
    }

    @FXML
    private void handleDeleteItem() {
        SaleRequestDTO.SalesItemDTO selected = salesItemTableView.getSelectionModel().getSelectedItem();
        if (selected != null) {
            salesItemsData.remove(selected);
            if (selectedItem == selected) selectedItem = null;
            clearSalesItemInputs();
        } else {
            showAlert(AlertType.WARNING, "No Selection", "Select an item to delete.");
        }
    }

    // ------------------- SUBMIT -------------------

    @FXML
    private void handleSubmit() {
        if (!validateInputs()) return;

        try {
            SaleRequestDTO dto = new SaleRequestDTO();
            dto.setCustomerName(customerNameField.getText());
            dto.setCustomerMobile(customerMobileField.getText());
            dto.setCustomerEmail(customerEmailField.getText());
            dto.setCustomerAddress(customerAddressField.getText());
            dto.setCustomerGstin(customerGstinField.getText());
            dto.setInvoiceDate(invoiceDatePicker.getValue());
            dto.setDiscount(parseDoubleSafe(discountField.getText()));
            dto.setGstPercent(parseDoubleSafe(gstPercentField.getText()));
            dto.setRemarks(remarksField.getText());
            dto.setPaymentMode(paymentModeBox.getValue());
            if ("Other".equals(paymentModeBox.getValue())) {
                dto.setOtherPaymentMode(otherPaymentModeField.getText());
            }
            dto.setItems(new ArrayList<>(salesItemsData));

            String json = mapper.writeValueAsString(dto);
            HttpRequest request = HttpRequest.newBuilder()
                    .uri(URI.create(ApiService.getBaseUrl() + "/sales"))
                    .header("Content-Type", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(json))
                    .build();

            client.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                    .thenAccept(response -> Platform.runLater(() -> {
                        if (response.statusCode() >= 200 && response.statusCode() < 300) {
                            showAlert(AlertType.INFORMATION, "Success", "Sale saved successfully!");
                            resetForm();
                        } else {
                            showErrorAlert("Error: " + response.body());
                        }
                    }))
                    .exceptionally(e -> {
                        Platform.runLater(() -> showErrorAlert("Connection error: " + e.getMessage()));
                        return null;
                    });

        } catch (Exception e) {
            e.printStackTrace();
            showErrorAlert("Unexpected error: " + e.getMessage());
        }
    }

    // ------------------- HELPERS -------------------

    private void fetchAndSetNextInvoiceNumber() {
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create(ApiService.getBaseUrl() + "/sales/next-invoice-number"))
                .header("Content-Type", "application/json")
                .GET()
                .build();

        client.sendAsync(request, HttpResponse.BodyHandlers.ofString())
                .thenAccept(response -> {
                    if (response.statusCode() == 200) {
                        try {
                            Map<String, String> responseMap = mapper.readValue(response.body(), Map.class);
                            String nextInvoiceNumber = responseMap.get("nextInvoiceNumber");
                            Platform.runLater(() -> invoiceNoField.setText(nextInvoiceNumber));
                        } catch (Exception e) {
                            Platform.runLater(() -> invoiceNoField.setPromptText("Error fetching invoice"));
                        }
                    }
                })
                .exceptionally(e -> {
                    Platform.runLater(() -> invoiceNoField.setPromptText("Connection Error"));
                    return null;
                });
    }

    private void clearSalesItemInputs() {
        itemNameField.clear();
        hsnCodeField.clear();
        purityField.clear();
        grossWeightField.clear();
        netWeightField.clear();
        ratePerGramField.clear();
        makingChargeField.clear();
        totalPriceField.clear();
    }

    private void resetForm() {
        customerNameField.clear();
        customerMobileField.clear();
        customerEmailField.clear();
        customerAddressField.clear();
        customerGstinField.clear();
        invoiceDatePicker.setValue(LocalDate.now());
        paymentModeBox.getSelectionModel().clearSelection();
        otherPaymentModeField.clear();
        discountField.setText("0");
        gstPercentField.setText("3");
        remarksField.clear();
        salesItemsData.clear();
        clearSalesItemInputs();
        clearFieldHighlights();
        updateInvoiceTotals();
        fetchAndSetNextInvoiceNumber();
        selectedItem = null;
    }

    private double parseDoubleSafe(String text) {
        try { return (text == null || text.isBlank()) ? 0.0 : Double.parseDouble(text.trim()); }
        catch (NumberFormatException e) { return 0.0; }
    }

    private void showErrorAlert(String message) {
        Alert alert = new Alert(AlertType.ERROR);
        alert.setTitle("Validation Error");
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }

    private void showAlert(AlertType type, String title, String content) {
        Alert alert = new Alert(type);
        alert.setTitle(title);
        alert.setHeaderText(null);
        alert.setContentText(content);
        alert.showAndWait();
    }
}
