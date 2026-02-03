package com.services;

import com.models.ChatUser;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ChatUserService {

    private Connection connection;

    public ChatUserService(Connection connection) {
        this.connection = connection;
    }

    public List<ChatUser> getAllUsers() throws SQLException {
        List<ChatUser> list = new ArrayList<>();

        String sql = "SELECT r.r_id, r.r_fullname FROM registration r, chat_users c WHERE c.user_id=r.r_id";
        PreparedStatement ps = connection.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            ChatUser cu = new ChatUser(
                    rs.getInt(1),
                    rs.getString(2)
            );
            list.add(cu);
        }

        return list;
    }
}
