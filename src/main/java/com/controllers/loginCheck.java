package com.controllers;

import com.configuration.jdbcconnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import com.models.registration;
import com.services.proservices;

import java.io.IOException;

@WebServlet("/lcheck")
public class loginCheck extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        registration r = new registration();
        r.setEmail(email);
        r.setPassword(password);

        try {
            proservices ps = new proservices(jdbcconnection.getConnection());

            // STEP 1 → Check User Login
            boolean userLogin = ps.checklogin(r);

            if (userLogin) {
                System.out.println("✅ USER LOGIN SUCCESS");

                HttpSession session = req.getSession();
                session.setAttribute("loggedUser", email);
                session.setAttribute("role", "user");
                session.setAttribute("user_id", ps.getUserId(r));

                resp.sendRedirect("index.jsp");
                return;
            }

            // STEP 2 → Check Admin Login
            boolean adminLogin = ps.checkadlogin(r);

            if (adminLogin) {
                System.out.println("✅ ADMIN LOGIN SUCCESS");

                HttpSession session = req.getSession();
                session.setAttribute("loggedUser", email);
                session.setAttribute("role", "admin");

                resp.sendRedirect("admin.jsp");
                return;
            }

            // STEP 3 → No user/admin found
            System.out.println("❌ INVALID LOGIN");
            resp.sendRedirect("login.jsp?error=invalid");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
