package com.deepak.servlet;

import com.deepak.dao.DoctorDAO;
import com.deepak.model.Doctor;
import com.deepak.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateDoctorServlet")
public class UpdateDoctorServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !"DOCTOR".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            DoctorDAO docDAO = new DoctorDAO();
            Doctor doc = docDAO.getDoctorByUserId(user.getId());

            if (doc != null) {
                // Get updated values from dashboard form
                double newFees = Double.parseDouble(request.getParameter("fees"));
                String newSpec = request.getParameter("specialization");

                doc.setFees(newFees);
                doc.setSpecialization(newSpec);

                docDAO.updateDoctor(doc); // You need this method in DoctorDAO
                response.sendRedirect("dashboard.jsp?updateSuccess=true");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=update_failed");
        }
    }
}