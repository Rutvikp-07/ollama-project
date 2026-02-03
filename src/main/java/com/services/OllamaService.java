package com.services;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

public class OllamaService {

    // Helper method to safely escape JSON string (basic)
    private String jsonEscape(String str) {
        if (str == null) return null;
        return str.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\b", "\\b")
                .replace("\f", "\\f")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }

    public String getChatResponse(String prompt) throws IOException {
        URL url = new URL("http://127.0.0.1:11434/api/generate");
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();

        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setDoOutput(true);

        // Use your custom model "disha:latest"
        String jsonInput = "{"
                + "\"model\":\"disha:latest\","
                + "\"prompt\":\"" + jsonEscape(prompt) + "\","
                + "\"num_predict\":250,"
                + "\"temperature\":0.3,"
                + "\"stop\":\"<|end|>\","
                + "\"stream\":false"
                + "}";

        try (OutputStream os = conn.getOutputStream()) {
            os.write(jsonInput.getBytes(StandardCharsets.UTF_8));
        }

        StringBuilder responseBuilder = new StringBuilder();
        try (BufferedReader br = new BufferedReader(
                new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8))) {

            String line;
            while ((line = br.readLine()) != null) {
                int idx = line.indexOf("\"response\":\"");
                if (idx != -1) {
                    String part = line.substring(idx + 12);
                    int end = part.indexOf("\"");
                    if (end != -1) {
                        part = part.substring(0, end);
                    }
                    responseBuilder.append(part);
                }
            }
        } finally {
            conn.disconnect();
        }

        return responseBuilder.toString().replace("\\n", "\n");
    }
}
