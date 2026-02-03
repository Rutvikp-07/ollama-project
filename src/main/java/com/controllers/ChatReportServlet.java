package com.controllers;

import com.configuration.jdbcconnection;
import com.models.ChatMessage;
import com.services.ChatService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ChatReportServlet")
public class ChatReportServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = request.getParameter("userId");

        if (userId == null || userId.isEmpty()) {
            response.sendRedirect("chat_history.jsp");
            return;
        }

        try {
            ChatService cs = new ChatService(jdbcconnection.getConnection());
            List<ChatMessage> chatList = cs.getUserChat(userId);

            request.setAttribute("userId", userId);
            request.setAttribute("chatList", chatList);

            request.getRequestDispatcher("chat_conversation.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading chat history.");
        }
    }
}
