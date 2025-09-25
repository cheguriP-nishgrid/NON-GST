package org.nishgrid.clienterp.service;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import org.nishgrid.clienterp.model.LicenseResponse;
import org.nishgrid.clienterp.util.SystemInfo;

import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

public class LicenseApiService {

    private static final String API_URL = ApiService.getBaseUrl()+"/license/validate";

    /**
     * Validate a license key with the backend.
     * Automatically sends the system ID of the current machine.
     *
     * @param licenseKey The license key entered by the user
     * @return LicenseResponse object containing validation status and license details
     */
    public LicenseResponse validateLicense(String licenseKey) {
        if (licenseKey == null || licenseKey.isBlank()) {
            System.err.println("License key is empty.");
            return null;
        }

        try {
            // Step 1: Setup HTTP connection
            URL url = new URL(API_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setDoOutput(true);

            // Step 2: Create request JSON
            JsonObject jsonRequest = new JsonObject();
            jsonRequest.addProperty("licenseKey", licenseKey);
            jsonRequest.addProperty("systemId", SystemInfo.getSystemId()); // dynamically detected

            // Step 3: Send JSON request
            try (OutputStream os = conn.getOutputStream()) {
                byte[] input = jsonRequest.toString().getBytes(StandardCharsets.UTF_8);
                os.write(input, 0, input.length);
            }

            // Step 4: Parse JSON response
            int responseCode = conn.getResponseCode();
            if (responseCode == HttpURLConnection.HTTP_OK) {
                try (InputStreamReader reader = new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8)) {
                    return new Gson().fromJson(reader, LicenseResponse.class);
                }
            } else {
                System.err.println("License validation failed: HTTP " + responseCode);
            }

        } catch (Exception e) {
            System.err.println("Error while validating license: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }
}
