package org.nishgrid.clienterp.controller;

import javafx.application.HostServices;
import javafx.application.Platform;
import javafx.collections.FXCollections;
import javafx.fxml.FXML;
import javafx.scene.control.*;
import javafx.scene.control.cell.PropertyValueFactory;
import javafx.stage.FileChooser;
import org.nishgrid.clienterp.MainApp;
import org.nishgrid.clienterp.model.BackupLog;
import org.nishgrid.clienterp.service.ApiService;
import org.nishgrid.clienterp.util.AuthContext;

import java.io.File;
import java.time.LocalDateTime;
import java.util.Optional;

public class BackupController {

    private final ApiService apiService = new ApiService();
    // The explicit HttpClient definition below is unusual but does not cause the reported AuthException.
    // The actual HTTP reliance is on the apiService wrapper.
    // private final HttpClient httpClient = new HttpClient() { ... };
    private final HostServices hostServices = MainApp.getAppHostServices();
    private final String API_BASE_URL = ApiService.getBaseUrl();

    @FXML private Button importSqlButton;
    @FXML private TableView<BackupLog> logTable;
    @FXML private TableColumn<BackupLog, LocalDateTime> colTimestamp;
    @FXML private TableColumn<BackupLog, String> colAction;
    @FXML private TableColumn<BackupLog, String> colFileName;
    @FXML private TableColumn<BackupLog, String> colStatus;
    @FXML private TableColumn<BackupLog, String> colUser;
    @FXML private TableColumn<BackupLog, String> colRemarks;

    @FXML
    public void initialize() {
        setupTable();
        loadLogs();
    }

    private void setupTable() {
        colTimestamp.setCellValueFactory(new PropertyValueFactory<>("performedAt"));
        colAction.setCellValueFactory(new PropertyValueFactory<>("actionType"));
        colFileName.setCellValueFactory(new PropertyValueFactory<>("fileName"));
        colStatus.setCellValueFactory(new PropertyValueFactory<>("status"));
        colUser.setCellValueFactory(new PropertyValueFactory<>("performedBy"));
        colRemarks.setCellValueFactory(new PropertyValueFactory<>("remarks"));
    }


    private void loadLogs() {
        if (!AuthContext.isAuthenticated()) {
            logTable.setItems(FXCollections.emptyObservableList());
            new Alert(Alert.AlertType.ERROR, "Authentication required to view logs.").show();
            return;
        }

        apiService.getBackupLogs().thenAccept(logs ->
                Platform.runLater(() -> {
                    logTable.getItems().clear();
                    logTable.setItems(FXCollections.observableArrayList(logs));
                })
        ).exceptionally(e -> {
            Platform.runLater(() -> new Alert(Alert.AlertType.ERROR, "Failed to load logs: " + e.getMessage()).show());
            return null;
        });
    }


    @FXML
    private void handleExportSql() {
        if (!AuthContext.isAuthenticated()) {
            new Alert(Alert.AlertType.ERROR, "Authentication required to export.").show();
            return;
        }
        if (hostServices != null) {
            // Sends JWT via query parameter (required for browser security bypass)
            hostServices.showDocument(API_BASE_URL+"/backup/export/sql?token=" + AuthContext.getJwtToken());
            refreshLogsAfterAction();
        }
    }

    @FXML
    private void handleExportExcel() {
        if (!AuthContext.isAuthenticated()) {
            new Alert(Alert.AlertType.ERROR, "Authentication required to export.").show();
            return;
        }
        if (hostServices != null) {
            // Sends JWT via query parameter (required for browser security bypass)
            hostServices.showDocument(API_BASE_URL+"/backup/export/excel?token=" + AuthContext.getJwtToken());
            refreshLogsAfterAction();
        }
    }

    @FXML
    private void handleImportSql() {
        if (!AuthContext.isAuthenticated()) {
            new Alert(Alert.AlertType.ERROR, "Authentication required to import.").show();
            return;
        }

        Alert confirmation = new Alert(Alert.AlertType.CONFIRMATION);
        confirmation.setTitle("Confirm Restore");
        confirmation.setHeaderText("This will overwrite all existing data.");
        confirmation.setContentText("This action cannot be undone. Are you sure you want to proceed?");

        Optional<ButtonType> result = confirmation.showAndWait();
        if (result.isPresent() && result.get() == ButtonType.OK) {
            FileChooser fileChooser = new FileChooser();
            fileChooser.setTitle("Select SQL Backup File");
            fileChooser.getExtensionFilters().add(new FileChooser.ExtensionFilter("SQL Files", "*.sql"));
            File selectedFile = fileChooser.showOpenDialog(importSqlButton.getScene().getWindow());

            if (selectedFile != null) {
                // apiService handles adding the Authorization header for this POST request
                apiService.importSqlBackup(selectedFile).thenAccept(response -> {
                    Platform.runLater(() -> {
                        if (response.statusCode() == 200) {
                            new Alert(Alert.AlertType.INFORMATION, "Database restored successfully!").show();
                        } else {
                            new Alert(Alert.AlertType.ERROR, "Restore failed: " + response.body()).show();
                        }
                        loadLogs();
                    });
                }).exceptionally(e -> {
                    Platform.runLater(() -> new Alert(Alert.AlertType.ERROR, "Failed to send file: " + e.getMessage()).show());
                    return null;
                });
            }
        }
    }

    private void refreshLogsAfterAction() {
        new java.util.Timer().schedule(new java.util.TimerTask() {
            @Override
            public void run() {
                Platform.runLater(() -> loadLogs());
            }
        }, 2000);
    }
}