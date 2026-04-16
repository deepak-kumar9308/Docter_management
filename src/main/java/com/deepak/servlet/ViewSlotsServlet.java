package com.deepak.servlet;

import com.deepak.dao.SlotDAO;
import com.deepak.model.Slot;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ViewSlotsServlet")
public class ViewSlotsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // 1. Get the Doctor ID from the URL
            int doctorId = Integer.parseInt(request.getParameter("doctorId"));

            // 2. Fetch available slots using DAO
            SlotDAO slotDAO = new SlotDAO();
            List<Slot> availableSlots = slotDAO.getAvailableSlotsByDoctor(doctorId);

            // 3. Pass the slots to the JSP
            request.setAttribute("slots", availableSlots);
            request.getRequestDispatcher("view-slots.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("dashboard.jsp?error=invalid_doctor");
        }
    }
}