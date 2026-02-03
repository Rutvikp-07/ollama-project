package com.controllers;

import com.configuration.jdbcconnection;
import com.models.ChatUser;
import com.services.ChatUserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.util.List;

@WebServlet("/chat-users")
public class ChatUserList extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Connection conn = jdbcconnection.getConnection();
            ChatUserService service = new ChatUserService(conn);

            List<ChatUser> users = service.getAllUsers();

            request.setAttribute("users", users);

            request.getRequestDispatcher("chat_history.jsp")
                    .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
