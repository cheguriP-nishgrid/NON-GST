package org.nishgrid.clienterp.controller;

import javafx.fxml.FXML;
import javafx.scene.control.Button;
import javafx.scene.image.Image;
import javafx.scene.image.ImageView;
import javafx.stage.FileChooser;
import javafx.stage.Window;
import java.io.*;
import java.sql.*;

public class HomeController {

    @FXML private ImageView clientImageView;

    // It's generally better practice to load this from a configuration file
    // or pass it in, rather than hardcoding. For this example, we'll keep it.
    private final String UNIQUE_ID = "52f4c43d-0e21-49d1-bb34-a4134f8b3080";

    @FXML
    public void initialize() {
        // Load the client photo from the database when the controller initializes
        loadClientPhotoFromDB();
    }

    @FXML
    private void handleChangePhoto() {
        FileChooser fileChooser = new FileChooser();
        fileChooser.setTitle("Choose Profile Image");
        // Set extension filters to only allow image files
        fileChooser.getExtensionFilters().addAll(
                new FileChooser.ExtensionFilter("Image Files", "*.png", "*.jpg", "*.jpeg")
        );

        // Get the current window to show the file chooser dialog
        Window stage = clientImageView.getScene().getWindow();
        File file = fileChooser.showOpenDialog(stage);

        if (file != null) {
            try (InputStream inputStream = new FileInputStream(file)) {
                // Save the selected photo to the database
                savePhotoToDatabase(inputStream);
                // Update the ImageView with the newly selected photo
                clientImageView.setImage(new Image(new FileInputStream(file)));
            } catch (IOException e) {
                // Print stack trace for debugging file I/O errors
                System.err.println("Error reading selected image file: " + e.getMessage());
                e.printStackTrace();
            }
        }
    }

    private void savePhotoToDatabase(InputStream inputStream) {
        // SQL query to check if a record for the unique_id already exists
        String checkQuery = "SELECT id FROM client_photo WHERE unique_id = ?";
        // SQL query to insert a new photo
        String insertQuery = "INSERT INTO client_photo (unique_id, photo) VALUES (?, ?)";
        // SQL query to update an existing photo
        String updateQuery = "UPDATE client_photo SET photo = ? WHERE unique_id = ?";

        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/nishgrid", "root", "YourNewPassword")) {
            // Prepare statement to check for existing record
            PreparedStatement checkStmt = conn.prepareStatement(checkQuery);
            checkStmt.setString(1, UNIQUE_ID);
            ResultSet rs = checkStmt.executeQuery();

            if (rs.next()) {
                // If record exists, update the photo
                PreparedStatement updateStmt = conn.prepareStatement(updateQuery);
                updateStmt.setBlob(1, inputStream); // Set the InputStream as a BLOB
                updateStmt.setString(2, UNIQUE_ID);
                updateStmt.executeUpdate();
                System.out.println("Photo updated successfully.");
            } else {
                // If no record exists, insert a new one
                PreparedStatement insertStmt = conn.prepareStatement(insertQuery);
                insertStmt.setString(1, UNIQUE_ID);
                insertStmt.setBlob(2, inputStream); // Set the InputStream as a BLOB
                insertStmt.executeUpdate();
                System.out.println("Photo inserted successfully.");
            }
        } catch (SQLException e) {
            // Print stack trace for debugging database errors
            System.err.println("Database error while saving photo: " + e.getMessage());
            e.printStackTrace();
        }
    }

    private void loadClientPhotoFromDB() {
        // SQL query to retrieve the photo for the unique_id
        String query = "SELECT photo FROM client_photo WHERE unique_id = ?";
        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/nishgrid", "root", "YourNewPassword");
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, UNIQUE_ID);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                // Get the photo as an InputStream (BLOB)
                InputStream is = rs.getBinaryStream("photo");
                if (is != null) {
                    // Set the ImageView with the image loaded from the InputStream
                    clientImageView.setImage(new Image(is));
                    is.close(); // Close the input stream after loading
                } else {
                    System.out.println("No photo found for unique ID: " + UNIQUE_ID);
                    // Optionally set a default image if no photo is in DB
                    // clientImageView.setImage(new Image(getClass().getResourceAsStream("/path/to/default_placeholder.png")));
                }
            } else {
                System.out.println("No record found for unique ID: " + UNIQUE_ID);
                // Optionally set a default image if no record is in DB
                // clientImageView.setImage(new Image(getClass().getResourceAsStream("/path/to/default_placeholder.png")));
            }

        } catch (SQLException e) {
            // Print stack trace for debugging database errors
            System.err.println("Database error while loading photo: " + e.getMessage());
            e.printStackTrace();
        } catch (IOException e) {
            // Print stack trace for debugging input stream closing errors
            System.err.println("Error closing input stream: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
