package com.deepak.servlet;

import com.deepak.model.User;
import com.deepak.model.Doctor;
import com.deepak.dao.DoctorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // If the user is a doctor, fetch their professional details too
        if ("DOCTOR".equals(user.getRole())) {
            DoctorDAO doctorDAO = new DoctorDAO();
            Doctor doctor = doctorDAO.getDoctorByUserId(user.getId());
            request.setAttribute("doctorDetails", doctor);
        }

        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}