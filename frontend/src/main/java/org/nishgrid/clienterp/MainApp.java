package org.nishgrid.clienterp;

import javafx.application.Application;
import javafx.application.HostServices;
import javafx.fxml.FXMLLoader;
import javafx.scene.Scene;
import javafx.scene.image.Image;
import javafx.stage.Stage;
import org.nishgrid.clienterp.util.ConfigManager;

public class MainApp extends Application {

    private static HostServices hostServices;

    @Override
    public void start(Stage primaryStage) throws Exception {
        hostServices = getHostServices(); // Add this line to capture the HostServices

        primaryStage.getIcons().add(new Image(getClass().getResourceAsStream("/favicon.png")));

        ConfigManager config = new ConfigManager();

        if (!config.isSetupCompleted()) {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/fxml/license_key.fxml"));
            primaryStage.setTitle("Enter License Key");
            primaryStage.setScene(new Scene(loader.load()));
            primaryStage.setResizable(true);
        } else if (!config.isClientDetailsCompleted()) {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/fxml/client_details.fxml"));
            primaryStage.setTitle("Client Form");
            primaryStage.setScene(new Scene(loader.load()));
            primaryStage.setResizable(false);
        } else {
            FXMLLoader loader = new FXMLLoader(getClass().getResource("/fxml/login_form.fxml"));
            primaryStage.setTitle("Login");
            primaryStage.setScene(new Scene(loader.load()));
            primaryStage.setResizable(true);
        }

        primaryStage.show();
    }

    // Add this method so your controllers can access HostServices
    public static HostServices getAppHostServices() {
        return hostServices;
    }

    public static void main(String[] args) {
        launch(args);
    }
}