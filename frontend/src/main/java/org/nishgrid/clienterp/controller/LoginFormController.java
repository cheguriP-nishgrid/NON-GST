package org.nishgrid.clienterp.controller;

import com.fasterxml.jackson.databind.ObjectMapper;
import javafx.application.Platform;
import javafx.fxml.FXML;
import javafx.fxml.FXMLLoader;
import javafx.scene.Node;
import javafx.scene.Scene;
import javafx.scene.control.*;
import javafx.stage.Stage;

import java.awt.event.ActionEvent;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Map;

public class LoginFormController {

    @FXML private TextField emailField;
    @FXML private PasswordField passwordField;
    @FXML private Button loginButton;
    @FXML private Label messageLabel;
    @FXML private Label dateLabel;
    @FXML private Label timeLabel;

    public void initialize() {
        updateDateTime();
    }

    private void updateDateTime() {
        DateTimeFormatter dateFormat = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        DateTimeFormatter timeFormat = DateTimeFormatter.ofPattern("hh:mm a");
        LocalDateTime now = LocalDateTime.now();
        dateLabel.setText("Date: " + now.format(dateFormat));
        timeLabel.setText("Time: " + now.format(timeFormat));
    }

    private final ObjectMapper objectMapper = new ObjectMapper();

    @FXML
    private void handleLogin() {
        String email = emailField.getText().trim();
        String password = passwordField.getText();

        if (email.isEmpty() || password.isEmpty()) {
            setMessage("Please enter both Email and Password.", "red");
            return;
        }

        Map<String, String> payload = Map.of("email", email, "password", password);

        try {
            Map<String, Object> response = postRequest("http://localhost:8080/api/login", payload);

            String status = (String) response.get("status");
            String message = (String) response.get("message");

            if ("SUCCESS".equalsIgnoreCase(status)) {
                setMessage(message, "green");

                // ✅ Open single dashboard
                openDashboard("/fxml/Admin1Dashboard.fxml", "Dashboard");

                // ✅ Close login window
                Stage currentStage = (Stage) loginButton.getScene().getWindow();
                currentStage.close();

            } else {
                setMessage(message != null ? message : "Login failed.", "red");
            }

        } catch (Exception ex) {
            ex.printStackTrace();
            setMessage("Error: " + ex.getMessage(), "red");
        }
    }

    private Map<String, Object> postRequest(String urlStr, Map<String, String> payload) throws Exception {
        URL url = new URL(urlStr);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setDoOutput(true);

        try (OutputStream os = conn.getOutputStream()) {
            objectMapper.writeValue(os, payload);
        }

        InputStream is = (conn.getResponseCode() < 400) ? conn.getInputStream() : conn.getErrorStream();
        return objectMapper.readValue(is, Map.class);
    }

    private void openDashboard(String fxmlPath, String title) {
        try {
            FXMLLoader loader = new FXMLLoader(getClass().getResource(fxmlPath));
            Scene scene = new Scene(loader.load());
            Stage stage = new Stage();
            stage.setTitle(title);
            stage.setScene(scene);
            stage.show();
        } catch (Exception ex) {
            ex.printStackTrace();
            setMessage("Error opening dashboard: " + ex.getMessage(), "red");
        }
    }
    @FXML
    private void handleCloseApp() {
        Platform.exit();
    }
    private void setMessage(String msg, String color) {
        messageLabel.setText(msg);
        messageLabel.setStyle("-fx-text-fill: " + color + ";");
    }
    @FXML
    private void handleForgotPassword() {
        // Open forgot password dialog or screen
    }

    @FXML
    private void handleSignInClick() {
        // Open forgot password dialog or screen
    }

    @FXML
    private void handleMinimize(ActionEvent event) {
        Stage stage = (Stage) ((Node) event.getSource()).getScene().getWindow();
        stage.setIconified(true);
    }

    @FXML
    private void handleMaximizeRestore(ActionEvent event) {
        Stage stage = (Stage) ((Node) event.getSource()).getScene().getWindow();
        stage.setMaximized(!stage.isMaximized());
    }

    @FXML
    private void handleCloseApp(ActionEvent event) {
        Platform.exit();
    }
}
