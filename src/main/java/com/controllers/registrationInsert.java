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
import java.math.BigInteger;

@WebServlet("/regiinsert")
public class registrationInsert extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
    String a=req.getParameter("name");
    String b= req.getParameter("email");
    long c=Long.parseLong(req.getParameter("mob"));
    String p1= req.getParameter("password1");
    String p2= req.getParameter("password2");

    if (!p1.equals(p2)){
        resp.sendRedirect("login.jsp");
    }

        registration r=new registration();
        r.setFname(a);
        r.setEmail(b);
        r.setMob(c);
        r.setPassword(p1);

        try {
            proservices ps=new proservices(jdbcconnection.getConnection());
            boolean bl=ps.insert(r);
            if (bl){
                System.out.println("insert");
                resp.sendRedirect("login.jsp");
            }
        }
        catch (Exception e){
            e.printStackTrace();
        }

    }
}
