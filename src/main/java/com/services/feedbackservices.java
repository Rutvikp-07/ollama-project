package com.services;

import com.models.feedback;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class feedbackservices {
    Connection con;

    public feedbackservices(Connection con) {
        this.con = con;
    }

    public boolean insert(feedback f) throws Exception {
        boolean bl = false;
        String sql = "insert into feedback(f_name,f_email,f_rating,f_msg) values(?,?,?,?)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, f.getName());
            ps.setString(2, f.getEmail());
            ps.setString(3, f.getRating());
            ps.setString(4, f.getMsg());
            int i = ps.executeUpdate();
            if (i == 1) {
                bl = true;
                System.out.println("feedback inserted");
            }
        }
        return bl;
    }

    public List<feedback> allrecords() throws Exception {
        List<feedback> list = new ArrayList<>();
        String sql = "select * from feedback order by f_id desc";
        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                feedback f = new feedback();
                f.setId(rs.getInt("f_id"));
                f.setName(rs.getString("f_name"));
                f.setEmail(rs.getString("f_email"));
                f.setRating(rs.getString("f_rating"));
                f.setMsg(rs.getString("f_msg"));
                list.add(f);
            }
        }
        return list;
    }

    public boolean delete(int id) throws Exception {
        boolean bl = false;
        String sql = "delete from feedback where f_id = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            int i = ps.executeUpdate();
            if (i == 1) {
                bl = true;
                System.out.println("record deleted");
            }
        }
        return bl;
    }

    // Total feedback count
    public int getTotalFeedbackCount() throws Exception {
        String sql = "SELECT COUNT(*) FROM feedback";
        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
            else return 0;
        }
    }

    // Recent feedback count (last 7 days)
    public int getRecentFeedbackCount() throws Exception {
        String sql = "SELECT COUNT(*) FROM feedback WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)";
        // Make sure `created_at` exists in your feedback table; otherwise update the column name
        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
            else return 0;
        }
    }

    // Replied feedback count (assuming you have a boolean or status column 'replied')
    public int getRepliedFeedbackCount() throws Exception {
        String sql = "SELECT COUNT(*) FROM feedback WHERE replied = TRUE";
        // Adjust condition to fit your DB schema
        try (PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
            else return 0;
        }
    }

    // Pagination: get feedback page with offset and limit
    public List<feedback> getFeedbackPage(int offset, int limit) throws Exception {
        List<feedback> feedbackList = new ArrayList<>();
        String sql = "SELECT * FROM feedback ORDER BY f_id asc LIMIT ? OFFSET ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ps.setInt(2, offset);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    feedback f = new feedback();
                    f.setId(rs.getInt("f_id"));
                    f.setName(rs.getString("f_name"));
                    f.setEmail(rs.getString("f_email"));
                    f.setRating(rs.getString("f_rating"));
                    f.setMsg(rs.getString("f_msg"));
                    feedbackList.add(f);
                }
            }
        }
        return feedbackList;
    }
}
