package com.controllers;

import com.configuration.jdbcconnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.models.feedback;
import com.services.feedbackservices;

import java.io.IOException;

@WebServlet("/feedinsert")
public class feedbackinsert  extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name=req.getParameter("name");
        String email=req.getParameter("email");
        String rating=req.getParameter("rating");
        String msg=req.getParameter("msg");

        feedback f= new feedback();
        f.setName(name);
        f.setEmail(email);
        f.setRating(rating);
        f.setMsg(msg);

        try {
            feedbackservices fs=new feedbackservices(jdbcconnection.getConnection());
            boolean bl=fs.insert(f);
            if (bl){
                System.out.println("insert");
                resp.sendRedirect("thankyou.jsp");
            }
        }
        catch (Exception e){
            e.printStackTrace();
        }
    }
}
