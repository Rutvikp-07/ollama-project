package com.services;

import com.configuration.jdbcconnection;
import com.models.registration;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class proservices {
    Connection con;
    public proservices(Connection con) {
        this.con=con;
    }
//    userregistration
    public boolean insert(registration r) throws SQLException {
    boolean bl=false;
    String sql="insert into registration(r_fullname,r_email,r_mob,r_password) values(?,?,?,?)";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1,r.getFname());
        ps.setString(2,r.getEmail());
        ps.setLong(3,r.getMob());
        ps.setString(4,r.getPassword());
        int i= ps.executeUpdate();
        if(i==1){
            bl=true;
            System.out.println("insert");
        }
        return bl;

    }
//check login info
    public boolean checklogin(registration r) throws SQLException {
        PreparedStatement ps = con.prepareStatement("select * from registration where r_email=? and r_password=?");
        ps.setString(1,r.getEmail());
        ps.setString(2,r.getPassword());

        ResultSet set=ps.executeQuery();
//        set.next();
        return set.next();

    }

    public Integer getUserId(registration r) throws SQLException {
        PreparedStatement ps = con.prepareStatement("select * from registration where r_email=? and r_password=?");
        ps.setString(1,r.getEmail());
        ps.setString(2,r.getPassword());

        ResultSet set=ps.executeQuery();
        set.next();
        return set.getInt("r_id");

    }
//    see all records in admin page
    public List<registration> allrecords() throws  SQLException {
        ArrayList<registration> list=new ArrayList<>();
        registration r=null;
        String s="select * from registration";
        PreparedStatement ps=con.prepareStatement(s);
        ResultSet set=ps.executeQuery();
        while (set.next()){
            r=new registration();
            r.setId(set.getInt("r_id"));
            r.setFname(set.getString("r_fullname"));
            r.setEmail(set.getString("r_email"));
            r.setMob(set.getLong("r_mob"));
            r.setPassword(set.getString("r_password"));
            list.add(r);
        }
        return list;
    }
//delete form admin user table
    public boolean delete(int id) throws SQLException {
    boolean bl=false;
    PreparedStatement ps= con.prepareStatement("delete from registration where r_id=?");
    ps.setInt(1,id);
    int i=ps.executeUpdate();
    if(i==1){
        bl=true;
        System.out.println("record delete");
    }
    return bl;

    }

    //    set admin password and username
    public boolean checkadlogin(registration r) throws SQLException {
        PreparedStatement ps = con.prepareStatement("select * from admin where a_username=? and a_password=?");
        ps.setString(1,r.getEmail());
        ps.setString(2,r.getPassword());

        ResultSet set=ps.executeQuery();
//        set.next();
        return set.next();
    }
}
