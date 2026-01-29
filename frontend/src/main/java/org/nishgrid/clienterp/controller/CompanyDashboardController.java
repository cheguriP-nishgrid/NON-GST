package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.DeserializationFeature;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import javafx.application.Platform;
import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.ProgressIndicator;
import javafx.scene.layout.HBox;
import org.nishgrid.clienterp.model.ClientDetails; // Changed DTO reference to model/DTO used by secured endpoint
import org.nishgrid.clienterp.service.ApiService;
import org.nishgrid.clienterp.util.AuthContext; // Import AuthContext
import org.nishgrid.clienterp.util.ConfigManager;

import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.http.HttpClient;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.temporal.ChronoUnit;
import java.util.Optional;
import java.util.concurrent.CompletableFuture;
import java.util.concurrent.Executors;

public class CompanyDashboardController {

    @FXML private HBox contentBox;
    @FXML private Label statusLabel;
    @FXML private Label daysRemainingLabel;
    @FXML private Label endDateLabel;
    @FXML private Label startDateLabel;
    @FXML private Label companyNameLabel;
    @FXML private Label fullNameLabel;
    @FXML private Label emailLabel;
    @FXML private Label gstLabel;
    @FXML private Label addressLabel;
    @FXML private ProgressIndicator loadingIndicator;

    private final ApiService apiService = new ApiService();
    private final ObjectMapper mapper = createMapper();
    private static final HttpClient SECURE_CLIENT = HttpClient.newHttpClient();

    private static ObjectMapper createMapper() {
        ObjectMapper mapper = new ObjectMapper();
        mapper.configure(DeserializationFeature.FAIL_ON_UNKNOWN_PROPERTIES, false);
        mapper.registerModule(new JavaTimeModule()); // Needed to parse LocalDate from backend
        return mapper;
    }

    @FXML
    public void initialize() {
        contentBox.setVisible(false);
        if (loadingIndicator != null) loadingIndicator.setVisible(true);

        if (!AuthContext.isAuthenticated()) {
            showError("Authentication required. Please log in first.");
            return;
        }

        loadDashboardData();
    }

    private void loadDashboardData() {
        contentBox.setVisible(false);
        if (loadingIndicator != null) loadingIndicator.setVisible(true);

        // Run network operation in a background thread (using platform runLater for UI updates)
        new Thread(() -> {
            try {
                Optional<ClientDetails> optionalClient = fetchSecuredClientDetails();

                if (optionalClient.isEmpty()) {
                    showError("No client configuration found in the ERP system.");
                    return;
                }

                ClientDetails clientInfo = optionalClient.get();

                // Safely extract dates from LicenseDetails
                LocalDate startDateObj = clientInfo.getLicenseDetails() != null ? clientInfo.getLicenseDetails().getStartDate() : null;
                LocalDate endDateObj = clientInfo.getLicenseDetails() != null ? clientInfo.getLicenseDetails().getEndDate() : null;

                String startDate = startDateObj != null ? startDateObj.toString() : "N/A";
                String endDate = endDateObj != null ? endDateObj.toString() : "N/A";

                LicenseCalculations calc = calculateLicenseStatus(endDate);

                Platform.runLater(() -> {
                    updateUI(clientInfo, startDate, endDate, calc);
                    if (loadingIndicator != null) loadingIndicator.setVisible(false);
                    contentBox.setVisible(true);
                });

            } catch (Exception e) {
                e.printStackTrace();
                Platform.runLater(() -> showError("Error fetching data: " + e.getMessage()));
            }
        }).start();
    }


    /**
     * Fetches client details from the local secured ERP backend using the stored JWT.
     */
    private Optional<ClientDetails> fetchSecuredClientDetails() {
        try {
            String endpoint = ApiService.getBaseUrl() + "/clients/my-details";

            // Assuming ApiService has a helper that returns a CompletableFuture<T>
            CompletableFuture<ClientDetails> future = apiService.sendAsync(
                    apiService.addAuthHeader(java.net.http.HttpRequest.newBuilder())
                            .uri(java.net.URI.create(endpoint))
                            .GET().build(),
                    new com.fasterxml.jackson.core.type.TypeReference<ClientDetails>() {}
            );

            return Optional.ofNullable(future.get()); // Blocks for result in the dedicated thread
        } catch (Exception e) {
            System.err.println("Error fetching client details securely: " + e.getMessage());
            return Optional.empty();
        }
    }


    private void updateUI(ClientDetails client, String startDate, String endDate, LicenseCalculations calc) {
        statusLabel.setText(calc.status());
        statusLabel.setStyle(calc.style());
        daysRemainingLabel.setText(calc.daysRemaining() + " days left");
        daysRemainingLabel.setStyle(calc.style());
        startDateLabel.setText(startDate);
        endDateLabel.setText(endDate);

        companyNameLabel.setText(client.getCompanyName());
        fullNameLabel.setText(client.getFullName());
        emailLabel.setText(client.getEmailAddress());
        gstLabel.setText(client.getGstNumber());
        addressLabel.setText(String.format("%s, %s, %s, %s - %s",
                client.getAddress(),
                client.getCity(),
                client.getState(),
                client.getCountry(),
                client.getPincode()));
    }

    private void showError(String message) {
        Platform.runLater(() -> {
            if (loadingIndicator != null) loadingIndicator.setVisible(false);
            contentBox.setVisible(true);
            companyNameLabel.setText(message);
            statusLabel.setText("Failed");
            statusLabel.setStyle("-fx-text-fill: #D32F2F;");
            daysRemainingLabel.setText("N/A");
        });
    }

    private LicenseCalculations calculateLicenseStatus(String endDateStr) {
        try {
            // FIX: Robust check for null/empty string
            if (endDateStr == null || endDateStr.isBlank() || "N/A".equals(endDateStr)) {
                throw new DateTimeParseException("Date data missing.", endDateStr, 0);
            }

            // Assume YYYY-MM-DD format (Standard for LocalDate.toString())
            LocalDate endDate = LocalDate.parse(endDateStr);
            long daysRemaining = ChronoUnit.DAYS.between(LocalDate.now(), endDate);

            if (daysRemaining <= 0)
                return new LicenseCalculations(0, "Expired", "-fx-text-fill: red; -fx-font-weight: bold;");
            else if (daysRemaining <= 10)
                return new LicenseCalculations(daysRemaining, "Expiring Soon", "-fx-text-fill: orange; -fx-font-weight: bold;");
            else
                return new LicenseCalculations(daysRemaining, "Active", "-fx-text-fill: green;");
        } catch (DateTimeParseException | NullPointerException e) {
            // Catches any parsing errors, correctly setting the status to Invalid Date
            return new LicenseCalculations(0, "Invalid Date", "-fx-text-fill: red;");
        }
    }

    private record LicenseCalculations(long daysRemaining, String status, String style) {}
}