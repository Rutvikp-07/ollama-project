package com.controllers;

import com.configuration.jdbcconnection;
import com.services.ChatService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;

@WebServlet("/ollama-chat")
public class OllamaChatServlet extends HttpServlet {

    // Helper method to safely escape user input for JSON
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

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        String message = request.getParameter("message");

        if (message == null || message.trim().isEmpty()) {
            response.getWriter().write("{\"error\": \"Message cannot be empty\"}");
            return;
        }

        String ollamaUrl = "http://localhost:11434/api/generate";
        HttpURLConnection conn = null;

        try {
            URL url = new URL(ollamaUrl);
            conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            conn.setRequestProperty("Content-Type", "application/json");

            // Escape message safely for JSON
            String escapedMessage = jsonEscape(message);

            // Use your custom model "disha:latest"
            String jsonInput =
                    "{"
                            + "\"model\": \"disha:latest\","
                            + "\"prompt\": \"" + escapedMessage + "\","
                            + "\"num_predict\": 250,"
                            + "\"temperature\": 0.3,"
                            + "\"stop\": \"<|end|>\","
                            + "\"stream\": false"
                            + "}";

            try (OutputStream os = conn.getOutputStream()) {
                os.write(jsonInput.getBytes(StandardCharsets.UTF_8));
            }

            int status = conn.getResponseCode();
            StringBuilder result = new StringBuilder();

            try (BufferedReader reader = new BufferedReader(
                    new InputStreamReader(
                            (status >= 200 && status < 300)
                                    ? conn.getInputStream()
                                    : conn.getErrorStream(),
                            StandardCharsets.UTF_8))) {

                String line;
                while ((line = reader.readLine()) != null) {
                    result.append(line);
                }
            }

            String responseText = result.toString();

            // Extract the response text from JSON
            String reply = responseText.replaceAll(".*\"response\"\\s*:\\s*\"(.*?)\".*", "$1");

            System.out.println("message:- "+message);
            System.out.println("output:- "+reply.replace("\"", "\\\""));

            ChatService service=new ChatService(jdbcconnection.getConnection());
            HttpSession session = request.getSession();

            service.insertChatUser(session.getAttribute("user_id"));
            service.insertChatMessage(session.getAttribute("user_id"), reply.replace("\"", "\\\""), message);

            if (isBadAIResponse(reply.replace("\"", "\\\""))) {
                service.insertUnansweredQuestion(session.getAttribute("user_id"), reply.replace("\"", "\\\""), message);
            }
            // Return response JSON to frontend safely escaping quotes
            response.getWriter().write("{\"response\": \"" + reply.replace("\"", "\\\"") + "\"}");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"error\": \"" +
                    e.getMessage().replace("\"", "\\\"") + "\"}");
        } finally {
            if (conn != null) conn.disconnect();
        }
    }
    public boolean isBadAIResponse(String reply) {
        if (reply == null) return true;

        String t = reply.toLowerCase().trim();

        String[] badPatterns = {
                "i don't know",
                "i dont know",
                "i am not sure",
                "i'm not sure",
                "cannot answer",
                "can't answer",
                "sorry",
                "i'm sorry",
                "not understand",
                "don't understand",
                "dont understand",
                "unable to answer",
                "no information",
                "as an ai",
                "i cannot"
        };

        for (String pattern : badPatterns) {
            if (t.contains(pattern)) {
                return true;
            }
        }

        return false;
    }

}
