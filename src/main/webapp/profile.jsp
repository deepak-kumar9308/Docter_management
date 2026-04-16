<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.deepak.model.User, com.deepak.model.Doctor"%>
<%
    User user = (User) session.getAttribute("user");
    Doctor doctor = (Doctor) request.getAttribute("doctorDetails");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile | CarePlus</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background-color: #f4f7f6; }
        .profile-card { border: none; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .avatar-circle { width: 100px; height: 100px; background: #3498db; color: white; display: flex; align-items: center; justify-content: center; font-size: 40px; border-radius: 50%; margin: 0 auto 20px; }
    </style>
</head>
<body>
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card profile-card p-5">
                <div class="avatar-circle">
                    <%= user.getName().substring(0,1).toUpperCase() %>
                </div>
                <h3 class="text-center fw-bold mb-4">Account Settings</h3>
                
                <form action="UpdateProfileServlet" method="POST">
                    <h6 class="text-muted text-uppercase small fw-bold mb-3">Basic Information</h6>
                    <div class="mb-3">
                        <label class="form-label text-secondary">Full Name</label>
                        <input type="text" name="name" class="form-control" value="<%= user.getName() %>">
                    </div>
                    <div class="mb-3">
                        <label class="form-label text-secondary">Email Address</label>
                        <input type="email" class="form-control" value="<%= user.getEmail() %>" disabled>
                        <small class="text-muted">Email cannot be changed.</small>
                    </div>

                    <% if("DOCTOR".equals(user.getRole()) && doctor != null) { %>
                        <hr class="my-4">
                        <h6 class="text-muted text-uppercase small fw-bold mb-3">Professional Details</h6>
                        <div class="mb-3">
                            <label class="form-label text-secondary">Specialization</label>
                            <input type="text" class="form-control" value="<%= doctor.getSpecialization() %>" disabled>
                        </div>
                        <div class="mb-3">
                            <label class="form-label text-secondary">Consultation Fees (₹)</label>
                            <input type="text" class="form-control" value="<%= doctor.getFees() %>" disabled>
                        </div>
                    <% } %>

                    <div class="mt-5 d-grid gap-2">
                        <button type="submit" class="btn btn-primary fw-bold">Update Profile</button>
                        <a href="dashboard.jsp" class="btn btn-light">Back to Dashboard</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>
</body>
</html>