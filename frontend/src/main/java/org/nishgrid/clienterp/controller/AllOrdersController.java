package org.nishgrid.clienterp.controller;

import javafx.collections.FXCollections;
import javafx.collections.ObservableList;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.layout.HBox;
import javafx.util.Callback;
import org.nishgrid.clienterp.model.InvoiceRow;

import java.time.LocalDate;
import java.util.Objects;

public class AllOrdersController {

    @FXML private TextField searchField;
    @FXML private ComboBox<String> statusFilterBox;
    @FXML private TableView<InvoiceRow> ordersTable;
    @FXML private TableColumn<InvoiceRow, String> invoiceNoCol;
    @FXML private TableColumn<InvoiceRow, String> customerNameCol;
    @FXML private TableColumn<InvoiceRow, LocalDate> invoiceDateCol;
    @FXML private TableColumn<InvoiceRow, String> salesTypeCol;
    @FXML private TableColumn<InvoiceRow, String> paymentModeCol;
    @FXML private TableColumn<InvoiceRow, Double> totalAmountCol;
    @FXML private TableColumn<InvoiceRow, Double> netAmountCol;
    @FXML private TableColumn<InvoiceRow, String> statusCol;
    @FXML private TableColumn<InvoiceRow, Void> actionsCol;

    private ObservableList<InvoiceRow> allInvoices = FXCollections.observableArrayList();

    @FXML
    public void initialize() {
        setupTableColumns();
        loadMockInvoices();

        statusFilterBox.setItems(FXCollections.observableArrayList("All", "Completed", "Pending", "Returned"));
        statusFilterBox.setValue("All");

        searchField.textProperty().addListener((obs, oldVal, newVal) -> handleFilter());
        statusFilterBox.setOnAction(e -> handleFilter());
    }

    private void setupTableColumns() {
        invoiceNoCol.setCellValueFactory(data -> data.getValue().invoiceNoProperty());
        customerNameCol.setCellValueFactory(data -> data.getValue().customerNameProperty());
        invoiceDateCol.setCellValueFactory(data -> data.getValue().invoiceDateProperty());
        salesTypeCol.setCellValueFactory(data -> data.getValue().salesTypeProperty());
        paymentModeCol.setCellValueFactory(data -> data.getValue().paymentModeProperty());
        totalAmountCol.setCellValueFactory(data -> data.getValue().totalAmountProperty().asObject());
        netAmountCol.setCellValueFactory(data -> data.getValue().netAmountProperty().asObject());
        statusCol.setCellValueFactory(data -> data.getValue().statusProperty());

        actionsCol.setCellFactory(createActionsColumn());
    }

    private Callback<TableColumn<InvoiceRow, Void>, TableCell<InvoiceRow, Void>> createActionsColumn() {
        return param -> new TableCell<>() {
            private final Button viewButton = new Button("View");
            private final HBox hBox = new HBox(viewButton);

            {
                viewButton.setOnAction(e -> {
                    InvoiceRow row = getTableView().getItems().get(getIndex());
                    Alert alert = new Alert(Alert.AlertType.INFORMATION, "View Invoice: " + row.getInvoiceNo());
                    alert.setHeaderText("Invoice Details");
                    alert.showAndWait();
                });
            }

            @Override
            protected void updateItem(Void item, boolean empty) {
                super.updateItem(item, empty);
                setGraphic(empty ? null : hBox);
            }
        };
    }

    private void loadMockInvoices() {
        allInvoices.clear();
        // THIS IS THE FIX: Add a sample ID as the first argument to each constructor call.
        allInvoices.addAll(
                new InvoiceRow(1L, "INV001", "Ravi Kumar", LocalDate.of(2025, 7, 25), "Cash", "UPI", 10000.00, 10300.00, "Completed"),
                new InvoiceRow(2L, "INV002", "Priya Sharma", LocalDate.of(2025, 7, 26), "Credit", "Bank Transfer", 15000.00, 15450.00, "Pending"),
                new InvoiceRow(3L, "INV003", "Anil Verma", LocalDate.of(2025, 7, 27), "EMI", "Card", 20000.00, 20600.00, "Returned"),
                new InvoiceRow(4L, "INV004", "Sneha Reddy", LocalDate.of(2025, 7, 28), "Cash", "Cash", 5000.00, 5150.00, "Completed")
        );
        ordersTable.setItems(allInvoices);
    }

    @FXML
    private void handleFilter() {
        String keyword = searchField.getText().toLowerCase().trim();
        String status = statusFilterBox.getValue();

        ObservableList<InvoiceRow> filtered = allInvoices.filtered(row ->
                (keyword.isEmpty() ||
                        row.getInvoiceNo().toLowerCase().contains(keyword) ||
                        row.getCustomerName().toLowerCase().contains(keyword))
                        &&
                        ("All".equals(status) || Objects.equals(row.getStatus(), status))
        );

        ordersTable.setItems(filtered);
    }
}