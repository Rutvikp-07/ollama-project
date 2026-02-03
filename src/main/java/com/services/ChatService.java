package com.services;

import com.models.ChatMessage;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ChatService {

    private Connection conn;

    public ChatService(Connection conn) {
        this.conn = conn;
    }

    // ✔ Fetch complete chat conversation of a user
    public List<ChatMessage> getUserChat(String userId) {
        List<ChatMessage> list = new ArrayList<>();

//        String sql =
//                "SELECT cm.message_id, cm.sender, cm.message, cm.timestamp " +
//                        "FROM chat_messages cm " +
//                        "JOIN chat_sessions cs ON cm.session_id = cs.session_id " +
//                        "WHERE cs.user_id = ? " +
//                        "ORDER BY cm.timestamp ASC";

        String sql="SELECT m.message_id, m.sender, m.message, m.created_at FROM chat_messages m WHERE user_id=?";

        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(userId));

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ChatMessage msg = new ChatMessage();

                msg.setSender(rs.getString(2));
                msg.setMessage(rs.getString(3));
                msg.setTimestamp(rs.getTimestamp(4));

                list.add(msg);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }


    public void insertChatUser(Object userId) throws SQLException {
//        String sql="INSERT INTO chat_users(user_id) VALUES (?)";
        String sql="INSERT INTO chat_users(user_id) SELECT ? WHERE NOT EXISTS (SELECT 1 FROM chat_users WHERE user_id = ? )";
        PreparedStatement ps=conn.prepareStatement(sql);
        ps.setInt(1,(int) userId);
        ps.setInt(2,(int) userId);


        int i=ps.executeUpdate();
        System.out.println("insertChatUser i is :- "+i);
    }

    public void insertChatMessage(Object userId, String replace, String message) throws SQLException {
        String sql="INSERT INTO chat_messages(user_id, sender, message) VALUES (?, ?, ?)";
        PreparedStatement ps=conn.prepareStatement(sql);
        ps.setInt(1,(int) userId);
        ps.setString(2,message);
        ps.setString(3,replace);


        int i=ps.executeUpdate();
        System.out.println("insertChatMessage i is :- "+i);
    }

    public void insertUnansweredQuestion(Object userId, String replace, String message) throws SQLException {
        String sql="INSERT INTO unanswered_user_chat(user_id, sender, message) VALUES(?, ?, ?)";
        PreparedStatement ps=conn.prepareStatement(sql);
        ps.setInt(1,(int) userId);
        ps.setString(2,message);
        ps.setString(3,replace);


        int i=ps.executeUpdate();
        System.out.println("insertChatUser i is :- "+i);
    }
}
