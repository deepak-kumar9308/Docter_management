<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.deepak.model.User, com.deepak.model.Doctor, com.deepak.dao.DoctorDAO"%>
<%
    // 1. Session Guard
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // 2. Fetch Doctor Details (only if role is DOCTOR)
    Doctor doc = null;
    if ("DOCTOR".equals(user.getRole())) {
        doc = new DoctorDAO().getDoctorByUserId(user.getId());
    }

    // Greeting Logic
    java.util.Calendar cal = java.util.Calendar.getInstance();
    int hour = cal.get(java.util.Calendar.HOUR_OF_DAY);
    String greeting = (hour < 12) ? "Good Morning" : (hour < 17) ? "Good Afternoon" : "Good Evening";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | CarePlus</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root { --sidebar-bg: #2c3e50; --main-bg: #f4f7f6; --accent: #3498db; }
        body { background-color: var(--main-bg); font-family: 'Segoe UI', Tahoma, sans-serif; overflow-x: hidden; }
        
        /* Sidebar Styling */
        .sidebar { min-height: 100vh; background: var(--sidebar-bg); color: white; position: fixed; z-index: 1000; width: 16.66%; }
        .sidebar a { color: #bdc3c7; text-decoration: none; padding: 15px 25px; display: block; transition: 0.3s; border-left: 4px solid transparent; }
        .sidebar a:hover, .sidebar a.active { background: #34495e; color: white; border-left: 4px solid var(--accent); }
        
        /* Main Layout */
        .main-content { margin-left: 16.66%; padding: 40px; }
        .welcome-banner { background: linear-gradient(135deg, #3498db, #8e44ad); color: white; border-radius: 20px; box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
        .stat-card { border: none; border-radius: 15px; box-shadow: 0 4px 10px rgba(0,0,0,0.05); transition: 0.3s; text-decoration: none; color: inherit; }
        .stat-card:hover { transform: translateY(-5px); box-shadow: 0 12px 20px rgba(0,0,0,0.1); }
        
        @media (max-width: 992px) {
            .sidebar { width: 250px; left: -250px; transition: 0.3s; }
            .main-content { margin-left: 0; }
        }
    </style>
</head>
<body>

<div class="container-fluid">
    <div class="row">
        <nav class="col-md-2 sidebar shadow">
            <div class="text-center py-5">
                <h3 class="fw-bold text-white"><i class="fas fa-heartbeat me-2"></i>CarePlus</h3>
                <span class="badge bg-info text-dark opacity-75">MCA Project v1.0</span>
            </div>
            <div class="mt-2">
                <a href="dashboard.jsp" class="active"><i class="fas fa-home me-2"></i> Overview</a>
                
                <% if("DOCTOR".equals(user.getRole())) { %>
                    <a href="create-slot.jsp"><i class="fas fa-calendar-plus me-2"></i> My Schedule</a>
                    <a href="MyAppointmentsServlet"><i class="fas fa-user-md me-2"></i> My Patients</a>
                <% } else { %>
                    <a href="DoctorListServlet"><i class="fas fa-search-plus me-2"></i> Find Doctors</a>
                    <a href="MyAppointmentsServlet"><i class="fas fa-history me-2"></i> My Bookings</a>
                <% } %>
                
                <a href="ProfileServlet"><i class="fas fa-id-card me-2"></i> My Profile</a>
                <hr class="mx-3 border-secondary">
                <a href="LogoutServlet" class="text-danger"><i class="fas fa-sign-out-alt me-2"></i> Sign Out</a>
            </div>
        </nav>

        <main class="col-md-10 main-content">
            
            <% if("true".equals(request.getParameter("updateSuccess"))) { %>
                <div class="alert alert-success alert-dismissible fade show border-0 shadow-sm mb-4" role="alert">
                    <i class="fas fa-check-circle me-2"></i> <strong>Updated!</strong> Your professional fees have been saved.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>

            <div class="welcome-banner p-5 mb-5 position-relative overflow-hidden">
                <div class="row align-items-center">
                    <div class="col-md-8 position-relative" style="z-index: 2;">
                        <h1 class="fw-bold mb-1 text-capitalize"><%= greeting %>, <%= user.getName().split(" ")[0] %>!</h1>
                        <p class="fs-5 opacity-75 mb-0">Role: <span class="badge bg-white text-primary rounded-pill"><%= user.getRole() %></span></p>
                    </div>
                    <div class="col-md-4 text-end opacity-25">
                        <i class="fas <%= user.getRole().equals("DOCTOR") ? "fa-stethoscope" : "fa-user-injured" %> fa-8x"></i>
                    </div>
                </div>
            </div>

            <div class="row g-4">
                <div class="col-md-4">
                    <a href="MyAppointmentsServlet" class="card stat-card p-4 bg-white border-start border-primary border-5 h-100">
                        <div class="d-flex align-items-center">
                            <div class="bg-primary bg-opacity-10 p-3 rounded-circle me-3">
                                <i class="fas fa-calendar-check fa-2x text-primary"></i>
                            </div>
                            <div>
                                <h6 class="text-muted mb-0">Appointments</h6>
                                <h3 class="fw-bold mb-0">View All</h3>
                            </div>
                        </div>
                    </a>
                </div>

                <div class="col-md-8">
                    <div class="card stat-card p-4 bg-white h-100 shadow-sm border-0">
                        <% if("DOCTOR".equals(user.getRole()) && doc != null) { %>
                            <h5 class="fw-bold mb-3">Manage Professional Profile</h5>
                            <form action="UpdateDoctorServlet" method="POST" class="row g-3">
                                <div class="col-md-6">
                                    <label class="small fw-bold text-muted">Specialization</label>
                                    <input type="text" name="specialization" class="form-control" value="<%= doc.getSpecialization() %>" required>
                                </div>
                                <div class="col-md-4">
                                    <label class="small fw-bold text-muted">Consultation Fee (₹)</label>
                                    <input type="number" name="fees" class="form-control" value="<%= doc.getFees() %>" required>
                                </div>
                                <div class="col-md-2 d-flex align-items-end">
                                    <button type="submit" class="btn btn-primary w-100">Update</button>
                                </div>
                            </form>
                        <% } else if("DOCTOR".equals(user.getRole())) { %>
                             <h5 class="fw-bold mb-3 text-warning">Incomplete Profile</h5>
                             <p class="small text-muted">Please click below to set up your professional details and fees.</p>
                             <a href="setup-doctor.jsp" class="btn btn-warning shadow-sm">Setup Profile</a>
                        <% } else { %>
                            <h5 class="fw-bold mb-4">Quick Actions</h5>
                            <div class="d-flex flex-wrap gap-3">
                                <a href="DoctorListServlet" class="btn btn-primary btn-lg shadow-sm px-4">
                                    <i class="fas fa-plus-circle me-2"></i>New Appointment
                                </a>
                                <a href="ProfileServlet" class="btn btn-outline-primary btn-lg px-4">
                                    <i class="fas fa-user-edit me-2"></i>Edit Profile
                                </a>
                            </div>
                        <% } %>
                    </div>
                </div>
            </div>

            <div class="mt-5 pt-3">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h4 class="fw-bold text-dark">System Status</h4>
                    <span class="text-muted small">Updated: <%= new java.text.SimpleDateFormat("dd MMM yyyy HH:mm").format(new java.util.Date()) %></span>
                </div>
                <div class="card border-0 p-4 bg-white shadow-sm rounded-4">
                    <div class="row align-items-center">
                        <div class="col-auto">
                            <i class="fas fa-shield-virus fa-3x text-success opacity-50"></i>
                        </div>
                        <div class="col">
                            <h6 class="fw-bold mb-1">HIPAA Compliant Environment</h6>
                            <p class="text-muted small mb-0">All medical interactions and PII data are encrypted at rest using AES-256 standards.</p>
                        </div>
                        <div class="col-auto">
                            <div class="d-flex align-items-center">
                                <div class="bg-success rounded-circle me-2" style="width: 10px; height: 10px;"></div>
                                <span class="text-success small fw-bold">Live Server</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>