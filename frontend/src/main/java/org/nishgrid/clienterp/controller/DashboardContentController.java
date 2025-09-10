package org.nishgrid.clienterp.controller;

import javafx.fxml.FXML;
import javafx.scene.control.Button;
import javafx.scene.image.Image;
import javafx.scene.layout.*;
import javafx.stage.FileChooser;
import javafx.stage.Window;

import java.io.File;

public class DashboardContentController {

    @FXML
    private VBox rootVBox;

    @FXML
    private void handleChangePhoto() {
        System.out.println("Change Photo clicked");

        FileChooser fileChooser = new FileChooser();
        fileChooser.setTitle("Select Background Image");
        // Optional: set extension filters to images only
        fileChooser.getExtensionFilters().addAll(
                new FileChooser.ExtensionFilter("Image Files", "*.png", "*.jpg", "*.jpeg", "*.gif", "*.bmp")
        );

        // Get current window from any control, here from rootVBox scene
        Window stage = rootVBox.getScene().getWindow();

        File selectedFile = fileChooser.showOpenDialog(stage);

        if (selectedFile != null) {
            try {
                Image image = new Image(selectedFile.toURI().toString());
                BackgroundSize backgroundSize = new BackgroundSize(
                        BackgroundSize.AUTO, BackgroundSize.AUTO, false, false, true, true);
                BackgroundImage backgroundImage = new BackgroundImage(
                        image,
                        BackgroundRepeat.NO_REPEAT,
                        BackgroundRepeat.NO_REPEAT,
                        BackgroundPosition.CENTER,
                        backgroundSize);

                rootVBox.setBackground(new Background(backgroundImage));

                System.out.println("Background image set to: " + selectedFile.getAbsolutePath());
            } catch (Exception e) {
                e.printStackTrace();
                System.out.println("Failed to load image");
            }
        } else {
            System.out.println("No image selected");
        }
    }

    @FXML
    private void handleAddSale() {
        System.out.println("Add Sale clicked");
        // Your code here
    }

    @FXML
    private void handleAddPurchase() {
        System.out.println("Add Purchase clicked");
        // Your code here
    }

    @FXML
    private void handleCreateBarcode() {
        System.out.println("Create Barcode clicked");
        // Your code here
    }

    @FXML
    private void handleEmployeeRegistration() {
        System.out.println("Employee Registration clicked");
        // Your code here
    }
}
