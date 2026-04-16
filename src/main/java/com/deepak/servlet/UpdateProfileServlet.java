package com.deepak.servlet;

import com.deepak.dao.UserDAO;
import com.deepak.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        if (currentUser != null) {
            // 1. Get updated name from form
            String newName = request.getParameter("name");
            
            // 2. Update the object
            currentUser.setName(newName);
            
            // 3. Save to Database
            UserDAO userDAO = new UserDAO();
            userDAO.updateUser(currentUser);
            
            // 4. Update the Session with fresh data
            session.setAttribute("user", currentUser);
            
            response.sendRedirect("ProfileServlet?updateSuccess=true");
        } else {
            response.sendRedirect("login.jsp");
        }
    }
}