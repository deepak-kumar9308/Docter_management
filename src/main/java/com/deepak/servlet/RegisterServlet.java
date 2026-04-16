package com.deepak.servlet;

import com.deepak.model.User;
import com.deepak.util.HibernateUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Retrieve data from form
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        // 2. Create User Object
        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(role);

        // 3. Save to Database using try-with-resources (Automatic Session Closing)
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            
            session.persist(user); // Hibernate 6 uses persist instead of save
            
            tx.commit();
            
            // 4. Success: Redirect to Login
            request.setAttribute("successMsg", "Registration Successful! Please Login.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            // 5. Error: Redirect back to Register with error message
            request.setAttribute("errorMsg", "Registration Failed! Email might already be registered.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}