package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import javafx.animation.KeyFrame;
import javafx.animation.PauseTransition;
import javafx.animation.Timeline;
import javafx.application.Platform;
import javafx.event.EventHandler;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Node;
import javafx.scene.Parent;
import javafx.scene.control.Label;
import javafx.scene.image.Image;
import javafx.scene.input.KeyEvent;
import javafx.scene.input.MouseEvent;
import javafx.scene.layout.StackPane;
import javafx.stage.Stage;
import javafx.util.Duration;
import org.nishgrid.clienterp.model.LicenseResponse;
import org.nishgrid.clienterp.util.ConfigManager;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.time.temporal.ChronoUnit;

public class Admin1DashboardController {

    @FXML private StackPane mainContent;
    @FXML private Label dateTimeLabel;
    @FXML private Label userNameLabel;
    @FXML private Label expiryDaysLabel;
    @FXML private Label clientCompanyLabel;
    @FXML private Label developedByLabel;

    private final DateTimeFormatter dateTimeFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
    private PauseTransition inactivityTimer;

    @FXML
    public void initialize() {
        handleHome();
        startClock();
        loadClientDetailsFromAPI();
        Platform.runLater(() -> {
            setupInactivityLogout();
            try {
                Stage stage = (Stage) mainContent.getScene().getWindow();
                stage.getIcons().add(new Image(getClass().getResourceAsStream("/favicon.png")));
            } catch (Exception e) {
                e.printStackTrace();
            }
        });
    }

    private void startClock() {
        Timeline clock = new Timeline(
                new KeyFrame(Duration.ZERO, e -> dateTimeLabel.setText(LocalDateTime.now().format(dateTimeFormatter))),
                new KeyFrame(Duration.seconds(1))
        );
        clock.setCycleCount(Timeline.INDEFINITE);
        clock.play();
    }

    private void loadView(String fxml) {
        try {
            Node view = FXMLLoader.load(getClass().getResource("/fxml/" + fxml));
            mainContent.getChildren().setAll(view);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void loadClientDetailsFromAPI() {
        String licenseKey = ConfigManager.getInstance().getLicenseKey();
        if (licenseKey == null || licenseKey.isBlank()) {
            showLicenseError("License key missing. Please enter a valid key.");
            return;
        }

        new Thread(() -> {
            try {
                URL url = new URL("https://client-nishgrid.co.in/api/license/by-key/" + licenseKey);
                HttpURLConnection conn = (HttpURLConnection) url.openConnection();
                conn.setRequestMethod("GET");
                conn.setRequestProperty("Accept", "application/json");
                conn.connect();

                int responseCode = conn.getResponseCode();
                if (responseCode != 200) {
                    showLicenseError("Failed to fetch license details. Response: " + responseCode);
                    return;
                }

                InputStream inputStream = conn.getInputStream();
                ObjectMapper mapper = new ObjectMapper();
                mapper.configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
                LicenseResponse response = mapper.readValue(inputStream, LicenseResponse.class);

                if (!response.isValid()) {
                    showLicenseError("License not valid on this system. Contact NishGrid.");
                    return;
                }

                Platform.runLater(() -> updateDashboard(response));

            } catch (Exception e) {
                e.printStackTrace();
                showLicenseError("Error fetching license details.");
            }
        }).start();
    }

    private void updateDashboard(LicenseResponse response) {
        clientCompanyLabel.setText(response.getCompanyName() != null ? response.getCompanyName() : "Unknown Company");
        userNameLabel.setText(response.getFullName() != null ? response.getFullName() : "Unknown User");

        try {
            LocalDate expiryDate = LocalDate.parse(response.getEndDate());
            long daysLeft = ChronoUnit.DAYS.between(LocalDate.now(), expiryDate);
            expiryDaysLabel.setText(daysLeft + " days left");
            if (daysLeft <= 10) expiryDaysLabel.setStyle("-fx-text-fill: red; -fx-font-weight: bold;");
        } catch (Exception e) {
            expiryDaysLabel.setText("N/A");
        }

        developedByLabel.setText("Developed by NishGrid Pvt Ltd");
    }

    private void showLicenseError(String message) {
        Platform.runLater(() -> {
            clientCompanyLabel.setText("Unknown Company");
            userNameLabel.setText("Unknown User");
            expiryDaysLabel.setText("License Error");
            developedByLabel.setText(message);
        });
    }

    private void setupInactivityLogout() {
        inactivityTimer = new PauseTransition(Duration.minutes(10));
        inactivityTimer.setOnFinished(event -> handleLogout());
        EventHandler<javafx.event.Event> activityHandler = event -> inactivityTimer.playFromStart();
        if (mainContent.getScene() != null) {
            mainContent.getScene().addEventFilter(MouseEvent.ANY, activityHandler);
            mainContent.getScene().addEventFilter(KeyEvent.ANY, activityHandler);
            inactivityTimer.playFromStart();
        }
    }

    @FXML
    private void handleLogout() {
        try {
            Parent loginView = FXMLLoader.load(getClass().getResource("/fxml/login_form.fxml"));
            mainContent.getScene().setRoot(loginView);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // --- All FXML button handlers ---
    @FXML private void handleDashboard() { loadView("DashboardContent.fxml"); }
    @FXML private void handleAddEmployee() { loadView("EmployeeRegistration.fxml"); }
    @FXML private void handleIDCard() { loadView("IdCardView.fxml"); }
    @FXML private void handleAttendance() { loadView("MainAttendanceView.fxml"); }
    @FXML private void handleViewEdit() { loadView("view_edit.fxml"); }
    @FXML private void handleSalary() { loadView("PayslipView.fxml"); }
    @FXML private void handleLeaves() { loadView("leave_request_form.fxml"); }
    @FXML private void handleExit() { loadView("EmployeeExitView.fxml"); }
    @FXML private void handleNewSale() { loadView("NewSale.fxml"); }
    @FXML private void handleAllOrders() { loadView("AllOrders.fxml"); }
    @FXML private void handleInvoices() { loadView("Invoices.fxml"); }
    @FXML private void handleCommisions() { loadView("sales_commissions.fxml"); }
    @FXML private void handleReturnSale() { loadView("ReturnSale.fxml"); }
    @FXML private void handleExchangeItem() { loadView("ExchangeItem.fxml"); }
    @FXML private void handleDiscountConfig() { loadView("discount_config.fxml"); }
    @FXML private void handleViewGoldRates() { loadView("gold_rates.fxml"); }
    @FXML private void handleSmsLogs() { loadView("sms_logs.fxml"); }
    @FXML private void handleEmailLogs() { loadView("email_logs.fxml"); }
    @FXML private void handleGiftVouchers() { loadView("gift_vouchers.fxml"); }
    @FXML private void handleCustomerKyc() { loadView("kyc_form.fxml"); }
    @FXML private void handleGstr1() { loadView("gstr1.fxml"); }
    @FXML private void handleGstr3b() { loadView("gstr3b.fxml"); }
    @FXML private void handleHsnSummary() { loadView("hsn_summary.fxml"); }
    @FXML private void handleExports() { loadView("gstexports.fxml"); }
    @FXML private void handleHome() { loadView("Home.fxml"); }
    @FXML private void handleVendorProduct() { loadView("VendorProductView.fxml"); }
    @FXML private void handlePurchaseOrders() { loadView("PurchaseOrderView.fxml"); }
    @FXML private void handleGrn() { loadView("GrnView.fxml"); }
    @FXML private void handleVendorInvoices() { loadView("PurchaseInvoiceView.fxml"); }
    @FXML private void handlePayments() { loadView("VendorPaymentView.fxml"); }
    @FXML private void handlePurchaseReturns() { loadView("PurchaseReturnView.fxml"); }
    @FXML private void handlePurchaseAuditLogs() { loadView("LogView.fxml"); }
    @FXML private void handleAttachDocuments() { loadView("PurchaseDocumentView.fxml"); }
    @FXML private void handleBarcodeTracking() { loadView("BarcodeView.fxml"); }
    @FXML private void handleOtherExpenses() { loadView("OtherExpenseView.fxml"); }
    @FXML private void handleExpenseReturns() { loadView("OtherExpenseReturnView.fxml"); }
    @FXML private void handleExpenseExchanges() { loadView("OtherExpenseExchangeView.fxml"); }
    @FXML private void handleExpenseReports() { loadView("ExpenseReportView.fxml"); }
    @FXML private void handleViewCancelledLogs() { loadView("CancelledExpenseLogView.fxml"); }
    @FXML private void handleDebitNotes() { loadView("DebitNoteView.fxml"); }
    @FXML private void handleDebitNoteFiles() { loadView("DebitNoteFileView.fxml"); }
    @FXML private void handleDebitNoteAuditLogs() { loadView("DebitNoteAuditLogView.fxml"); }
    @FXML private void handleCredittNotes() { loadView("CreditNoteView.fxml"); }
    @FXML private void handleCreditNoteAuditLogs() { loadView("CreditNoteAuditLogView.fxml"); }
    @FXML private void handleShowGenerateView() { loadView("generate-barcode-view.fxml"); }
    @FXML private void handleShowBackup() { loadView("BackupView.fxml"); }
    @FXML private void handleBankDetails() { loadView("BankDetailsView.fxml"); }
    @FXML private void handleSalesReport() { loadView("SalesReportContainer.fxml"); }
}
