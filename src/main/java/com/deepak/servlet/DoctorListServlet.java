package com.deepak.servlet;

import com.deepak.dao.DoctorDAO;
import com.deepak.model.Doctor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/DoctorListServlet")
public class DoctorListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Fetch all doctors from the DAO
        DoctorDAO dao = new DoctorDAO();
        List<Doctor> list = dao.getAllDoctors();

        // 2. Set as request attribute
        request.setAttribute("doctors", list);

        // 3. Forward to the JSP page
        request.getRequestDispatcher("doctor-list.jsp").forward(request, response);
    }
}