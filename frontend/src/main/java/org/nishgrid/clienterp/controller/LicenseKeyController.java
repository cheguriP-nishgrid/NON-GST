package org.nishgrid.clienterp.controller;

import javafx.application.Platform;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Scene;
import javafx.scene.control.Alert;
import javafx.scene.control.TextField;
import javafx.stage.Stage;
import org.nishgrid.clienterp.model.LicenseResponse;
import org.nishgrid.clienterp.util.ConfigManager;
import org.nishgrid.clienterp.util.SystemInfo;
import org.nishgrid.clienterp.service.LicenseApiService;

public class LicenseKeyController {

    @FXML
    private TextField licenseKeyField;

    private final LicenseApiService apiService = new LicenseApiService();

    @FXML
    private void handleOk() {
        String licenseKey = licenseKeyField.getText().trim();
        if (licenseKey.isEmpty()) {
            showAlert("Please enter a license key.");
            return;
        }

        LicenseResponse response = apiService.validateLicense(licenseKey);

        if (response == null) {
            showAlert("⚠️ No response from server. Please try again.");
            return;
        }

        if (!response.isValid()) {
            showAlert("❌ Invalid license key.");
            return;
        }

        if (response.isExpired()) {
            showAlert("⏳ This license key has expired.");
            return;
        }

        openClientDetailsForm(response);
    }

    @FXML
    private void handleCancel() {
        Platform.exit();
    }

    private void showAlert(String message) {
        Alert alert = new Alert(Alert.AlertType.INFORMATION);
        alert.setTitle("Information");
        alert.setHeaderText(null);
        alert.setContentText(message);
        alert.showAndWait();
    }

    private void openClientDetailsForm(LicenseResponse response) {
        try {
            // ✅ Use singleton instance
            ConfigManager config = ConfigManager.getInstance();
            String currentSystemId = SystemInfo.getSystemId();
            String storedSystemId = config.getSystemId();

            // Check system ID validity BEFORE saving
            if (storedSystemId != null && !storedSystemId.equals(currentSystemId)) {
                showAlert("⚠️ This license is not valid on this system.\nPlease contact NishGrid.");
                return;
            }

            // Save license to config.json
            config.saveLicenseDetails(response, currentSystemId, true);

            // Load appropriate screen
            boolean clientFormCompleted = config.isClientDetailsCompleted();

            FXMLLoader loader = new FXMLLoader(getClass().getResource(
                    clientFormCompleted ? "/fxml/login_form.fxml" : "/fxml/client_details.fxml"
            ));

            Scene scene = new Scene(loader.load());
            Stage stage = new Stage();
            stage.setScene(scene);
            stage.setTitle(clientFormCompleted ? "Login" : "Client Details Form");
            stage.show();

            if (!clientFormCompleted) {
                ClientDetailsController controller = loader.getController();
                controller.setLicenseResponse(response); // Pass license to prefill fields
            }

            Stage currentStage = (Stage) licenseKeyField.getScene().getWindow();
            currentStage.close();

        } catch (Exception e) {
            e.printStackTrace();
            showAlert("❌ Failed to open the next screen.\nDetails: " + e.getMessage());
        }
    }
}
