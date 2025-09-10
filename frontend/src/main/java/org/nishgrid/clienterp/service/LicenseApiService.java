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

    private static final String API_URL = "http://localhost:8080/api/license/validate";

    public LicenseResponse validateLicense(String licenseKey) {
        try {
            // Step 1: Setup connection
            URL url = new URL(API_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setDoOutput(true);

            // Step 2: Create request JSON
            JsonObject jsonRequest = new JsonObject();
            jsonRequest.addProperty("licenseKey", licenseKey);
            jsonRequest.addProperty("systemId", SystemInfo.getSystemId()); // your helper method

            // Step 3: Send request
            try (OutputStream os = conn.getOutputStream()) {
                byte[] input = jsonRequest.toString().getBytes(StandardCharsets.UTF_8);
                os.write(input, 0, input.length);
            }

            // Step 4: Parse response
            if (conn.getResponseCode() == 200) {
                InputStreamReader reader = new InputStreamReader(conn.getInputStream());
                return new Gson().fromJson(reader, LicenseResponse.class);
            } else {
                System.err.println("License validation failed: HTTP " + conn.getResponseCode());
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }
}
