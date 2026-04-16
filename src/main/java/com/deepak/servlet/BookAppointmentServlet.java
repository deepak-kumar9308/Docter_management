package com.deepak.servlet;

import com.deepak.dao.AppointmentDAO;
import com.deepak.dao.SlotDAO;
import com.deepak.model.Appointment;
import com.deepak.model.Slot;
import com.deepak.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/BookAppointmentServlet")
public class BookAppointmentServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get Logged-in Patient
        HttpSession session = request.getSession();
        User patient = (User) session.getAttribute("user");

        if (patient == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            // 2. Get Slot Details
            int slotId = Integer.parseInt(request.getParameter("slotId"));
            SlotDAO slotDAO = new SlotDAO();
            Slot slot = slotDAO.getSlotById(slotId);

            if (slot != null && !slot.isBooked()) {
                // 3. Create Appointment Object
                Appointment appt = new Appointment();
                appt.setPatient(patient);
                appt.setDoctor(slot.getDoctor());
                appt.setSlot(slot);
                appt.setStatus("BOOKED");

                // 4. Save Appointment
                AppointmentDAO apptDAO = new AppointmentDAO();
                apptDAO.saveAppointment(appt);

                // 5. Update Slot as Booked
                slot.setBooked(true);
                slotDAO.updateSlot(slot);

                // 6. Success Redirect
                response.sendRedirect("dashboard.jsp?bookingSuccess=true");
            } else {
                response.sendRedirect("DoctorListServlet?error=slot_taken");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=booking_failed");
        }
    }
}