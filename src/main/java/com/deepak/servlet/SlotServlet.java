package com.deepak.servlet;

import com.deepak.dao.DoctorDAO;
import com.deepak.dao.SlotDAO;
import com.deepak.model.Doctor;
import com.deepak.model.Slot;
import com.deepak.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/SlotServlet")
public class SlotServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get Logged-in User from Session
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser == null || !"DOCTOR".equals(currentUser.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // 2. Find the Doctor ID linked to this User
            DoctorDAO doctorDAO = new DoctorDAO();
            Doctor doctor = doctorDAO.getDoctorByUserId(currentUser.getId());

            if (doctor == null) {
                request.setAttribute("errorMsg", "Doctor profile not found. Please complete your profile.");
                request.getRequestDispatcher("dashboard.jsp").forward(request, response);
                return;
            }

            // 3. Retrieve Form Data
            String dateStr = request.getParameter("date");
            String startTime = request.getParameter("start");
            String endTime = request.getParameter("end");

            // Convert String date to java.util.Date
            Date slotDate = new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);

            // 4. Create and Populate Slot Object
            Slot slot = new Slot();
            slot.setDoctor(doctor);
            slot.setSlotDate(slotDate);
            slot.setStartTime(startTime);
            slot.setEndTime(endTime);
            slot.setBooked(false);

            // 5. Save using DAO
            SlotDAO slotDAO = new SlotDAO();
            slotDAO.saveSlot(slot);

            // 6. Redirect with Success
            response.sendRedirect("dashboard.jsp?slotSuccess=true");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("create-slot.jsp?error=true");
        }
    }
}