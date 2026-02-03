package com.controllers;

import com.configuration.jdbcconnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.services.proservices;

import java.io.IOException;

@WebServlet("/delete")
public class deleterecord extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id=Integer.parseInt(req.getParameter("id"));
        System.out.println(id);
        proservices ps=new proservices(jdbcconnection.getConnection());
        try {
            boolean bl=ps.delete(id);
            if (bl){
                resp.sendRedirect("adminuser.jsp");
            }
        }
        catch (Exception e){
            throw new RuntimeException();
        }
    }

}
