package com.deepak.servlet;

import com.deepak.dao.AppointmentDAO;
import com.deepak.dao.DoctorDAO;
import com.deepak.model.Appointment;
import com.deepak.model.Doctor;
import com.deepak.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/MyAppointmentsServlet")
public class MyAppointmentsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Get current user from session
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // 2. Security Check: Redirect if not logged in
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        AppointmentDAO apptDAO = new AppointmentDAO();
        List<Appointment> list = new ArrayList<>();

        try {
            // 3. Role-Based Logic
            if ("DOCTOR".equals(user.getRole())) {
                DoctorDAO docDAO = new DoctorDAO();
                Doctor doc = docDAO.getDoctorByUserId(user.getId());
                
                // SAFE CHECK: Ensure doctor profile exists before calling .getId()
                if (doc != null) {
                    list = apptDAO.getAppointmentsByDoctor(doc.getId());
                } else {
                    // Log the issue and send an empty list/error message
                    System.out.println("Warning: User " + user.getEmail() + " has DOCTOR role but no entry in 'doctors' table.");
                    request.setAttribute("errorMessage", "Your professional profile is not set up yet.");
                }
                
            } else {
                // Patient logic
                list = apptDAO.getAppointmentsByPatient(user.getId());
            }

            // 4. Pass data to JSP
            request.setAttribute("appointments", list);
            request.getRequestDispatcher("my-appointments.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=server_error");
        }
    }
}