package com.controllers;

import com.configuration.jdbcconnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.models.registration;
import com.services.proservices;

import java.io.IOException;

@WebServlet("/adlogin")
public class AdLoginCheck extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String a=req.getParameter("email");
        String b=req.getParameter("password");

        registration r=new registration();
        r.setEmail(a);
        r.setPassword(b);

        try {
            proservices ps=new proservices(jdbcconnection.getConnection());
            boolean bl=ps.checkadlogin(r);
            if (bl){
                System.out.println("successful");
                resp.sendRedirect("admin.jsp");
            }
            else {
                System.out.println("unsuccessful");
                resp.sendRedirect("adminlogin.jsp");
            }

        }
        catch (Exception e){
            e.printStackTrace();
        }
    }
}
