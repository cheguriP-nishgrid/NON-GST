package org.nishgrid.clienterp.controller;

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

import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Admin1DashboardController {

    @FXML private StackPane mainContent;
    @FXML private Label dateTimeLabel;
    @FXML private Label userNameLabel;
    @FXML private Label expiryDaysLabel;
    @FXML private Label clientCompanyLabel;
    @FXML private Label developedByLabel;

    private final DateTimeFormatter dateTimeFormatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");

    // Inactivity logout timer
    private PauseTransition inactivityTimer;
    @FXML
    public void initialize() {
        handleHome();
        startClock();
        loadClientDetailsFromDB();

        Platform.runLater(() -> {
            setupInactivityLogout();

            // ✅ This will now execute AFTER scene is attached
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
                new KeyFrame(Duration.ZERO, e -> {
                    LocalDateTime now = LocalDateTime.now();
                    dateTimeLabel.setText(now.format(dateTimeFormatter));
                }),
                new KeyFrame(Duration.seconds(1))
        );
        clock.setCycleCount(Timeline.INDEFINITE);
        clock.play();
    }

    private void loadDashboardContent() {
        try {
            Node dashboardView = FXMLLoader.load(getClass().getResource("/fxml/DashboardContent.fxml"));
            mainContent.getChildren().setAll(dashboardView);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void loadView(String fxml) {
        try {
            Node view = FXMLLoader.load(getClass().getResource("/fxml/" + fxml));
            mainContent.getChildren().setAll(view);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    private void loadClientDetailsFromDB() {
        String query = "SELECT company_name, full_name, end_date FROM nishgrid.license_data WHERE unique_id = 'ce260d30-4e75-47fb-8035-c8b729d9f929'";

        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/nishgrid", "root", "YourNewPassword");
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {

            if (rs.next()) {
                String companyName = rs.getString("company_name");
                String fullName = rs.getString("full_name");
                Date endDate = rs.getDate("end_date");

                LocalDate today = LocalDate.now();
                LocalDate expiryDate = endDate.toLocalDate();
                long daysLeft = java.time.temporal.ChronoUnit.DAYS.between(today, expiryDate);

                clientCompanyLabel.setText(companyName);
                userNameLabel.setText(fullName);
                expiryDaysLabel.setText(daysLeft + " days left");
                developedByLabel.setText("Developed by NishGrid Pvt Ltd");

                if (daysLeft <= 10) {
                    expiryDaysLabel.setStyle("-fx-text-fill: red; -fx-font-weight: bold;");
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
            clientCompanyLabel.setText("Unknown Company");
            userNameLabel.setText("Unknown User");
            expiryDaysLabel.setText("N/A");
        }
    }


    private void setupInactivityLogout() {
        inactivityTimer = new PauseTransition(Duration.minutes(10));
        inactivityTimer.setOnFinished(event -> {
            System.out.println("Auto-logout: User inactive for 10 minutes.");
            handleLogout();
        });

        EventHandler<javafx.event.Event> activityHandler = event -> resetInactivityTimer();

        if (mainContent.getScene() != null) {
            mainContent.getScene().addEventFilter(MouseEvent.ANY, activityHandler);
            mainContent.getScene().addEventFilter(KeyEvent.ANY, activityHandler);
            inactivityTimer.playFromStart();
        }
    }

    private void resetInactivityTimer() {
        if (inactivityTimer != null) {
            inactivityTimer.playFromStart();
        }
    }

    // === Logout ===
    @FXML
    private void handleLogout() {
        try {
            Parent loginView = FXMLLoader.load(getClass().getResource("/fxml/login_form.fxml"));
            mainContent.getScene().setRoot(loginView);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }


    @FXML private void handleDashboard() { loadDashboardContent(); }
    @FXML private void handleAddEmployee() { loadView("EmployeeRegistration.fxml"); }
    @FXML private void handleIDCard() { loadView("IdCardView.fxml"); }
    @FXML private void handleAttendance() { loadView("MainAttendanceView.fxml"); }
    @FXML private void handleViewEdit() { loadView("view_edit.fxml"); }
    @FXML private void handleSalary() { loadView("PayslipView.fxml"); }
    @FXML private void handleLeaves() { loadView("leave_request_form.fxml"); }
    @FXML private void handleExit() { loadView("EmployeeExitView.fxml"); }
    @FXML private void handleNewSale() { loadView("NewSale.fxml"); }
    @FXML private void handleAllOrders() { loadView("AllOrders.fxml"); }
    @FXML private void handleSalesReport() { loadView("sales_reports.fxml"); }
    @FXML private void handleInvoices() { loadView("Invoices.fxml"); }
    @FXML private void handleCommisions() { loadView("sales_commissions.fxml"); }
    @FXML private void handleAuditLogs() { loadView("sales_audit_logs.fxml"); }
    @FXML private void handleReturnSale() { loadView("ReturnSale.fxml"); }
    @FXML private void handleExchangeItem() { loadView("ExchangeItem.fxml"); }
    @FXML private void handleDiscountConfig() { loadView("discount_config.fxml"); }
    @FXML private void handleViewGoldRates() { loadView("gold_rates.fxml"); }
    @FXML private void handleSmsLogs() { loadView("sms_logs.fxml"); }
    @FXML private void handleWhatsappLogs() { loadView("whatsapp_logs.fxml"); }
    @FXML private void handleEmailLogs() { loadView("email_logs.fxml"); }
    @FXML private void handleLoyaltyPoints() { loadView("loyalty_points.fxml"); }
    @FXML private void handleGiftVouchers() { loadView("gift_vouchers.fxml"); }
    @FXML private void handleCustomerKyc() { loadView("kyc_form.fxml"); }
    @FXML private void handleGstr1() { loadView("gstr1.fxml"); }
    @FXML private void handleGstr3b() { loadView("gstr3b.fxml"); }
    @FXML private void handleHsnSummary() { loadView("hsn_summary.fxml"); }
    @FXML private void handleExports() { loadView("exports.fxml"); }
    @FXML private void handleEmployeeCommission() { loadView("sales_commissions.fxml"); }
    @FXML
    private void handleHome() {
        loadView("Home.fxml");
    }




    @FXML
    private void handleVendorProduct() {

        loadView("VendorProductView.fxml");
    }

    @FXML
    private void handlePurchaseOrders() {

        System.out.println("Navigate to Purchase Orders (Not Implemented Yet)");
         loadView("PurchaseOrderView.fxml");
    }

    @FXML
    private void handleGrn() {

        System.out.println("Navigate to GRN (Not Implemented Yet)");
         loadView("GrnView.fxml");
    }

    @FXML
    private void handleVendorInvoices() {

        System.out.println("Navigate to Vendor Invoices (Not Implemented Yet)");
         loadView("PurchaseInvoiceView.fxml");
    }

    @FXML
    private void handlePayments() {

        System.out.println("Navigate to Payments (Not Implemented Yet)");
         loadView("VendorPaymentView.fxml");
    }

    @FXML
    private void handlePurchaseReturns() {

        System.out.println("Navigate to Purchase Returns (Not Implemented Yet)");
         loadView("PurchaseReturnView.fxml");
    }



    @FXML
    private void handlePurchaseAuditLogs() {
        // Placeholder for the view that will show both status and audit logs
        System.out.println("Navigate to Purchase Audit Logs (Not Implemented Yet)");
         loadView("LogView.fxml");
    }


    @FXML
    private void handleAttachDocuments() {
        loadView("PurchaseDocumentView.fxml");
    }

    @FXML
    private void handleBarcodeTracking() {
        System.out.println("Barcode Tracking view not implemented yet.");
         loadView("BarcodeView.fxml");
    }

    @FXML
    private void handlePurchaseStatusLogs() {
        System.out.println("Purchase Status Logs view not implemented yet.");
        // loadView("PurchaseStatusLogView.fxml");
    }
    @FXML
    private void handleOtherExpenses() {
        // This will load the main screen for adding, viewing, editing, and deleting expenses.
        loadView("OtherExpenseView.fxml");
    }

    @FXML
    private void handleExpenseReturns() {
        // This will load the screen for managing expense returns/refunds.
        loadView("OtherExpenseReturnView.fxml");
    }

    @FXML
    private void handleExpenseExchanges() {
        // This will load the screen for managing expense exchanges.
        loadView("OtherExpenseExchangeView.fxml");
    }

    @FXML
    private void handleExpenseReports() {
        // This will load the screen for generating expense reports.
        loadView("ExpenseReportView.fxml");
    }
    @FXML
    private void handleViewCancelledLogs() {
        loadView("CancelledExpenseLogView.fxml");
    }

    @FXML
    private void handleDebitNotes() {

        loadView("DebitNoteView.fxml");
    }
    @FXML
    private void handleDebitNoteFiles() {
        loadView("DebitNoteFileView.fxml");
    }

    @FXML
    private void handleDebitNoteAuditLogs() {
        loadView("DebitNoteAuditLogView.fxml");
    }
    @FXML
    private void handleCredittNotes() {
        loadView("CreditNoteView.fxml");
    }
    @FXML
    private void handleCreditNoteAuditLogs() {
        loadView("CreditNoteAuditLogView.fxml");
    }

    @FXML
    private void handleShowGenerateView() {
        loadView("generate-barcode-view.fxml");
    }
    @FXML
    private void  handleShowBackup() {
        loadView("BackupView.fxml");
    }
    @FXML
    private void handleBankDetails() {
        loadView("BankDetailsView.fxml");
    }
}
