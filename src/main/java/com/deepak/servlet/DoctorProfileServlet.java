package com.deepak.servlet;

import com.deepak.dao.DoctorDAO;
import com.deepak.model.Doctor;
import com.deepak.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/DoctorProfileServlet")
public class DoctorProfileServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null || !"DOCTOR".equals(currentUser.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // 1. Get Form Data
            String spec = request.getParameter("specialization");
            String qual = request.getParameter("qualification");
            double fees = Double.parseDouble(request.getParameter("fees"));

            // 2. Create Doctor Object
            Doctor doctor = new Doctor();
            doctor.setUser(currentUser); // Link to current User ID
            doctor.setSpecialization(spec);
            doctor.setQualification(qual);
            doctor.setFees(fees);

            // 3. Save to Database
            DoctorDAO doctorDAO = new DoctorDAO();
            doctorDAO.saveDoctor(doctor);

            response.sendRedirect("dashboard.jsp?profileUpdated=true");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("setup-doctor.jsp?error=true");
        }
    }
}